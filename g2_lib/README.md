# g2_lib — Genero BDL Utility Library

A collection of reusable Genero BDL modules for use with Genero 4.00 and above.  
Author: Neil J Martin (neilm@4js.com)

> No warranty of any kind is included. Use at your own risk.

---

## Modules

### [g2_about.4gl](g2_about.4gl)
Dynamic "About" window that displays application, program, runtime, database, client, and environment information. Provides buttons to copy info to clipboard, save as JSON, show environment variables, show the licence, and show a readme file.

**Key function:** `g2_about()`

---

### [g2_appInfo.4gl](g2_appInfo.4gl)
Defines the `appInfo` record type used to hold application metadata (name, version, description, author, front-end type/version, OS, hostname, database, screen resolution, etc.).

**Key type:** `appInfo`  
**Key methods:** `progInfo()`, `appInfo()`, `getClientInfo()`, `setUserName()`

---

### [g2_aui.4gl](g2_aui.4gl)
AUI (Abstract User Interface) helper functions for dynamically building and manipulating Genero forms and windows via the DOM API.

**Key functions:**
| Function | Description |
|---|---|
| `g2_getWinNode(nam)` | Returns the `om.DomNode` for a named (or current) window |
| `g2_getFormNode(nam)` | Returns the form DOM node by name |
| `g2_getForm(nam)` | Returns the `ui.Form` object by name |
| `g2_genForm(nam)` | Dynamically creates a form and returns its node |
| `g2_addLabel(...)` | Adds a Label node to a grid/group |
| `g2_addField(...)` | Adds a FormField + widget node to a grid/group |
| `g2_addItem(...)` | Adds an Item node to a RadioGroup or similar |
| `g2_notify(msg)` | Shows/closes a lightweight notification window |
| `g2_winInfo(meth, txt, icon)` | Opens/updates/closes a floating info window |
| `g2_progBar(meth, val, txt)` | Opens/updates/closes a progress-bar window |
| `g2_showEnv()` | Shows key environment variables in a dynamic table |
| `g2_showReadMe()` | Displays the contents of a readme text file |
| `g2_showLicence()` | Displays Genero and GRE licence information |

---

### [g2_core.4gl](g2_core.4gl)
Core application functions: MDI/SDI setup, style/toolbar/topmenu/action-defaults loading, message and error dialogs, splash screen, client version checking, and program exit.

**Public globals:** `m_mdi`, `m_isUniversal`, `m_isGDC`, `m_isWS`, `m_appInfo`, `m_log`

**Key functions:**
| Function | Description |
|---|---|
| `g2_mdisdi(mode)` | Configures MDI child/container or SDI mode |
| `g2_loadStyles(name)` | Loads a `.4st` style file (client-aware) |
| `g2_loadActions(name)` | Loads an action-defaults file |
| `g2_loadToolBar(name)` | Loads a toolbar definition file |
| `g2_loadTopMenu(name)` | Loads a top-menu definition file |
| `g2_winMessage(title, msg, icon)` | Shows a modal message dialog |
| `g2_winQuestion(title, msg, ans, items, icon)` | Shows a modal question dialog with configurable buttons |
| `g2_message(msg)` | Displays a status-bar message with UI refresh |
| `g2_errPopup(msg)` | Shows an error popup |
| `g2_warnPopup(msg)` | Shows a warning popup |
| `g2_errMsg(file, line, err)` | Logs and displays an error (file + line context) |
| `g2_error()` | Default `WHENEVER ANY ERROR` handler |
| `g2_splash(dur, img, w, h)` | Opens/closes a splash-screen window |
| `g2_sleep(timeout)` | SIGINT-safe sleep |
| `g2_getImagePath()` | Returns the first path from `FGLIMAGEPATH` |
| `g2_exitProgram(stat, reason)` | Cleanly exits the program |
| `g2_chkClientVer(cli, ver, feat)` | Verifies minimum front-end version for a feature |

---

### [g2_db.4gl](g2_db.4gl)
Database connection management. Supports Informix, PostgreSQL, SQLite, MySQL, and SQL Server. Reads connection parameters from environment variables, `fglprofile`, or an encrypted custom JSON config file.

**Public type/global:** `dbInfo`, `m_db`

**Key methods on `dbInfo`:**
| Method | Description |
|---|---|
| `g2_connect(dbName)` | Connects to the named database, auto-detecting driver and source |
| `g2_getCustomDBInfo()` | Reads encrypted custom DB credentials from JSON |

---

### [g2_debug.4gl](g2_debug.4gl)
Debug message output to console and error log. Controlled by the `gl_dbgLev` variable (set via `FJS_GL_DBGLEV` environment variable).

**Key function:** `g2_dbgMsg(file, line, level, msg)`

Used via the `GL_DBGMSG(lev, msg)` macro defined in [g2_debug.inc](g2_debug.inc).

---

### [g2_encrypt.4gl](g2_encrypt.4gl)
String encryption and decryption using XML digital encryption (RSA + AES-256-CBC) and password-based symmetric encryption.

**Public type:** `encrypt`

**Key methods on `encrypt`:**
| Method | Description |
|---|---|
| `init(cert, key)` | Sets the certificate file and private key paths |
| `encrypt(str)` | Encrypts a string using the X.509 certificate (RSA + AES-256) |
| `decrypt(str)` | Decrypts a previously encrypted string using the private key |
| `g2_encStringPasswd(str, pass)` | Encrypts a string with a 32-char password (AES-256-CBC) |
| `g2_decStringPasswd(str, pass)` | Decrypts a password-encrypted string |

---

### [g2_init.4gl](g2_init.4gl)
Application initialisation: sets up logging, error handling, front-end detection, style/toolbar/action loading, and MDI mode. Should be called once at program startup.

**Public globals:** `g2_isParent`, `g2_log`, `g2_err`

**Key functions:**
| Function | Description |
|---|---|
| `g2_init(mdi, cfgname)` | Initialises the application (logging, error handler, FE detection, UI resources) |
| `g2_appClose()` | Handler for `ON CLOSE APPLICATION` |
| `g2_appTerm()` | Handler for `ON TERMINATE SIGNAL` (attempts rollback) |

---

### [g2_logging.4gl](g2_logging.4gl)
File-based logging with optional date-stamped filenames. Writes timestamped entries to `.log` / `.err` files. Also maintains a daily run-log.

**Public type:** `logger`

**Key methods on `logger`:**
| Method | Description |
|---|---|
| `init(dir, name, ext, useDate)` | Initialises the logger with directory, name, extension, and date flag |
| `logIt(msg)` | Appends a timestamped message to the log file |
| `logProgramRun(isParent, user, msg)` | Appends a run-log entry (start/stop audit) |
| `setLogDir(dir)` | Sets the log directory (creates it if missing) |
| `setLogName(name)` | Sets the log file name |
| `setLogExt(ext)` | Sets the file extension (default `.log`) |
| `setUseDate(flag)` | Controls whether the date is included in the filename |
| `getLogDir/Name/Ext()` | Getters for logging configuration |

---

### [g2_util.4gl](g2_util.4gl)
General-purpose utility functions for OS information and type conversion.

**Key functions:**
| Function | Description |
|---|---|
| `g2_getProductVer(prod)` | Returns the version string for a Genero product via `fpi -l` |
| `g2_strToDate(str)` | Converts a string to a `DATE` value |
| `g2_getHostname()` | Returns the server hostname (cross-platform) |
| `g2_getUname()` | Returns the OS name via `uname` |
| `g2_getLinuxVer()` | Returns the Linux distribution version string |

---

## Dependencies

```
g2_init
  ├── g2_core
  │     ├── g2_appInfo
  │     │     └── g2_util
  │     ├── g2_debug
  │     └── g2_logging
  │           └── g2_core (circular ref via errPopup/exitProgram)
  ├── g2_logging
  └── g2_debug

g2_about
  ├── g2_appInfo, g2_core, g2_aui, g2_util, g2_db

g2_aui
  ├── g2_core, g2_debug

g2_db
  ├── g2_core, g2_debug, g2_encrypt

g2_encrypt
  ├── g2_init, g2_logging
```

## Compatibility

Supports both:
- **Genero 3.20** (compiled with `&define gen320`) — uses flat `IMPORT FGL` references
- **Genero 4.00+** (default) — uses `PACKAGE g2_lib` with fully qualified `IMPORT FGL g2_lib.*`
