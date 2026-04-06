
.SUFFIXES: .42s .42f .42m .42r .str .per .4gl .msg .hlp

FGLFORM=fglform -M
FGLCOMP=fglcomp --make -M
FGLMKMSG=fglmkmsg
FGLMKSTR=fglmkstr

.msg.hlp:
	$(FGLMKMSG) $*.msg $*.hlp
.str.42s:
	$(FGLMKSTR) $*.str $*.42s
.per.42f:
	$(FGLFORM) $*.per
.4gl.42m:
	$(FGLCOMP) $*.4gl

export BASE=$(PWD)
export FGLIMAGEPATH=$(BASE):$(BASE)/pics:$(BASE)/pics/gmdi.txt
export FGLRESOURCEPATH=$(BASE)/etc
export FJS_GL_DBGLEV=3
#export FGLGBCDIR=$(FGLDIR)/web_utilities/gbc/gbc-clean
export FGLPROFILE=$(BASE)/etc/fglprofile
WC=./webcomponents
PROG=matDesTest
MAIN=$(PROG).42m
GWARUN ?= gwarun
GWABUILDTOOL ?= gwabuildtool

GWABIN=gwa_bin

all: $(MAIN) distbin/$(PROG)$(GENVER).gar

SOURCE=$(shell find . -name \*.4gl) $(shell find . -name \*.per)

clean:
	find . -name \*.42? -delete
	rm -rf $(GWABIN)
	rm -f distbin/$(PROG)$(GENVER).gar
	rm -f distbin/$(PROG)$(GENVER).gwa

run: $(MAIN)
	fglrun $(MAIN)

gar.deploy: distbin/$(PROG)$(GENVER).gar
	cd distbin && ./gar_deploy.sh $(PROG)$(GENVER)

gwa.build: all
	$(GWABUILDTOOL) -v --main-module $(MAIN) --output-dir $(GWABIN) --gbc $(FGLGBCDIR) --program-dir . --extra-asset ./etc/colour_names.txt --extra-asset ./etc/matDesTest.4st --extra-asset ./etc/default.4ad --webcomponent $(WC)/clock --webcomponent $(WC)/dclock --webcomponent $(WC)/colour --title "Material Design Test V1" 
gwa.run: gwa.build
	cd $(GWABIN) && gwasrv index.html

gwa.dist: gwa.build
	fglgar gwa --gwa $(GWABIN) --output distbin/$(PROG)$(GENVER).gwa

gwa.deploy: gwa.dist
	cd distbin && ./gwa_deploy.sh $(PROG)$(GENVER)

gwa.runapp:
	google-chrome --app=http://localhost/b/gwa/$(PROG)$(GENVER)/index.html
