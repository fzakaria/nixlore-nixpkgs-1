From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 12:31:31 +0000
Message-ID: <304943.c2069277454@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2069277454
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's just infinitely loading (this is via the Steam App)
> > In the console this popped up though
>
> re this one, when you test it next, are you still having this issue? ive tested every way to download mods i think and they all seem to be working for me currently
>
> ![image](https://private-user-images.githubusercontent.com/19894025/324330388-669576e9-7a40-40e7-8d0d-8fb412d67bf8.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTM3ODc2NDQsIm5iZiI6MTcxMzc4NzM0NCwicGF0aCI6Ii8xOTg5NDAyNS8zMjQzMzAzODgtNjY5NTc2ZTktN2E0MC00MGU3LThkMGQtOGZiNDEyZDY3YmY4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA0MjIlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNDIyVDEyMDIyNFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTBkNGY3YjY1ZmExNGVjZTY5ZjZiOTNkZGRiZjA5YzEyMGVkZTFhNDJmMzdiODQ5MGM2NWZmMmIzNjQ3Y2U4YmUmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.SOLKsW-76UiSUlTMcGYLfBFnBzHY7DrevOn2-qlb_6k)

![image](https://github.com/NixOS/nixpkgs/assets/97130632/bdd4a67b-5e6e-4955-a1f4-f80eb3b011b6)

DB Builder and selecting Steam, neither SteamCMD worked
![image](https://github.com/NixOS/nixpkgs/assets/97130632/25d4d504-bbef-44a9-b173-d7a87f6b27ce)
![image](https://github.com/NixOS/nixpkgs/assets/97130632/68b3254e-2287-438f-a00f-a40034937a58)
Here is how my location settings are laid out, Downloading mods via Steam Workshop still doesn't work. It just permanently buffers and throws this in the console:
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Sandboxing disabled by user.
Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/bin/qtwebengine_dictionaries'
Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/fclfgyckmjaz5pbcfava1m0crbs7g75v-qtwebengine-6.7.0/Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/fclfgyckmjaz5pbcfava1m0crbs7g75v-qtwebengine-6.7.0/libexec/qtwebengine_dictionaries'
libexec/qtwebengine_dictionaries'
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
js: Uncaught (in promise) TypeError: Cannot read properties of null (reading 'filter')
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: size in first frame's fcTL must match the size in IHDR
libpng warning: Skipped (ignored) a chunk between APNG chunks
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
libpng warning: iCCP: known incorrect sRGB profile
[S_API] SteamAPI_Init(): Loaded '/home/binary/.local/share/Steam/linux64/steamclient.so' OK.
[S_API FAIL] SteamAPI_Init() failed; connect to global user failed.[S_API FAIL] Tried to access Steam interface SteamUser021 before SteamAPI_Init succeeded.
Received signal 11 SEGV_MAPERR 000000000000
#0 0x7fb67ca84ce5 base::debug::CollectStackTrace()
#1 0x7fb67ca6cf26 base::debug::StackTrace::StackTrace()
#2 0x7fb67ca85169 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fb711e52f30 (/nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6+0x3ff2f)
#4 0x7fb668a10e16 <unknown>
#5 0x7fb710d78052 ffi_call_unix64
#6 0x7fb710d75ee5 ffi_call_int
#7 0x7fb710d76ad8 ffi_call
#8 0x7fb710d921cc _ctypes_callproc
#9 0x7fb710d943c1 PyCFuncPtr_call
#10 0x7fb7122015ad _PyObject_MakeTpCall.localalias
#11 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#12 0x7fb71232b57a _PyEval_Vector
#13 0x7fb71224ac15 _PyObject_FastCallDictTstate.localalias
#14 0x7fb71224b3dd slot_tp_init
#15 0x7fb7121af547 type_call
#16 0x7fb7122015ad _PyObject_MakeTpCall.localalias
#17 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#18 0x7fb71232b57a _PyEval_Vector
#19 0x7fb71221bb7c map_next
#20 0x7fb712251376 list_extend
#21 0x7fb712251734 list_vectorcall
#22 0x7fb71225ad93 PyObject_Vectorcall.localalias
#23 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#24 0x7fb71232b57a _PyEval_Vector
#25 0x7fb7120fa99c _PyEval_EvalFrameDefault.localalias
#26 0x7fb71232b57a _PyEval_Vector
#27 0x7fb7120fa99c _PyEval_EvalFrameDefault.localalias
#28 0x7fb71232b57a _PyEval_Vector
#29 0x7fb71224ab66 _PyObject_FastCallDictTstate.localalias
#30 0x7fb71224b3dd slot_tp_init
#31 0x7fb7121af547 type_call
#32 0x7fb7122015ad _PyObject_MakeTpCall.localalias
#33 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#34 0x7fb71232b57a _PyEval_Vector
#35 0x7fb71224ac15 _PyObject_FastCallDictTstate.localalias
#36 0x7fb71224b3dd slot_tp_init
#37 0x7fb7121af547 type_call
#38 0x7fb7122015ad _PyObject_MakeTpCall.localalias
#39 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#40 0x7fb71232b57a _PyEval_Vector
#41 0x7fb71224eb38 method_vectorcall
#42 0x7fb712234178 _PyVectorcall_Call
#43 0x7fb71231857d partial_call
#44 0x7fb7122015ad _PyObject_MakeTpCall.localalias
#45 0x7fb71225ad93 PyObject_Vectorcall.localalias
#46 0x7fb7120f7c5c _PyEval_EvalFrameDefault.localalias
#47 0x7fb71232b57a _PyEval_Vector
#48 0x7fb71224ebd4 method_vectorcall
#49 0x7fb7104ad42f (/nix/store/5k28gly890243jd9qx2lz1gps5ciaji5-pyside6-6.7.0/lib/python3.11/site-packages/PySide6/QtCore.abi3.so+0x2ad42e)
#50 0x7fb70fd2cde1 QThreadPrivate::start()
#51 0x7fb711ea1272 start_thread
#52 0x7fb711f1cdcc __clone3
  r8: 0000000000000000  r9: 0000000000000001 r10: 0000000000000000 r11: 0000000000000293
 r12: 00007fb5d95fe690 r13: 0000000000000000 r14: 00007fb5d95fe690 r15: 00007fb5d95fe600
  di: 00007fb661dec760  si: 0000000000000000  bp: 00007fb5d95fe480  bx: 00007fb5d95fe600
  dx: 0000000000000000  ax: 0000000000000000  cx: 0000000000000000  sp: 00007fb5d95fe470
  ip: 00007fb668a10e16 efl: 0000000000010206 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/nix/store/v3y0ipkjbbzklfyxnwrdh75gs8g6x58d-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
QThread: Destroyed while thread is still running
Received signal 6
#0 0x7fb67ca84ce5 base::debug::CollectStackTrace()
#1 0x7fb67ca6cf26 base::debug::StackTrace::StackTrace()
#2 0x7fb67ca85169 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fb711e52f30 (/nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6+0x3ff2f)
#4 0x7fb711ea2efc __pthread_kill_implementation
#5 0x7fb711e52e86 __GI_raise
#6 0x7fb711e3b935 __GI_abort
#7 0x7fb70fac2c9c qAbort()
#8 0x7fb70fb0b51e qt_message()
#9 0x7fb70fac3a93 QMessageLogger::fatal()
#10 0x7fb70fadcc74 QThread::~QThread()
#11 0x7fb7104aa170 (/nix/store/5k28gly890243jd9qx2lz1gps5ciaji5-pyside6-6.7.0/lib/python3.11/site-packages/PySide6/QtCore.abi3.so+0x2aa16f)
#12 0x7fb710b132c8 (/nix/store/5k28gly890243jd9qx2lz1gps5ciaji5-pyside6-6.7.0/lib/libpyside6.abi3.so.6.7.0+0x292c7)
#13 0x7fb710b42f32 Shiboken::BindingManager::visitAllPyObjects()
#14 0x7fb710b1308e PySide::destroyQCoreApplication()
#15 0x7fb710b16b5f PySide::runCleanupFunctions()
#16 0x7fb7104f47fc (/nix/store/5k28gly890243jd9qx2lz1gps5ciaji5-pyside6-6.7.0/lib/python3.11/site-packages/PySide6/QtCore.abi3.so+0x2f47fb)
#17 0x7fb712241062 cfunction_vectorcall_NOARGS
#18 0x7fb71224a9b4 atexit_callfuncs
#19 0x7fb712372900 Py_FinalizeEx.part.0
#20 0x7fb712372e06 Py_Exit.localalias
#21 0x7fb7123733e0 _PyErr_PrintEx
#22 0x7fb712376ad6 _PyRun_SimpleFileObject.localalias
#23 0x7fb712376ff1 _PyRun_AnyFileObject.localalias
#24 0x7fb71237990f Py_RunMain.localalias
#25 0x7fb711e3d10e __libc_start_call_main
#26 0x7fb711e3d1c9 __libc_start_main_alias_2
#27 0x000000401075 _start
  r8: 0000000000000007  r9: 0000000000000006 r10: 0000000000000008 r11: 0000000000000246
 r12: 00007ffdb28afb80 r13: 0000000000000006 r14: 00007fb710b1325a r15: 00007fb710b84690
  di: 0000000000037e2d  si: 0000000000037e2d  bp: 00007fb7126a8740  bx: 0000000000037e2d
  dx: 0000000000000006  ax: 0000000000000000  cx: 00007fb711ea2efc  sp: 00007ffdb28afa50
  ip: 00007fb711ea2efc efl: 0000000000000246 cgf: 002b000000000033 erf: 0000000000000000
 trp: 0000000000000000 msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
```
