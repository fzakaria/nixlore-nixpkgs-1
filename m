From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Sat, 20 Apr 2024 14:17:02 +0000
Message-ID: <304943.c2067687658@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2067687658
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://private-user-images.githubusercontent.com/97130632/324182645-048123f6-790c-4884-a439-4f46cc5c08b3.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTM2MjI2NjksIm5iZiI6MTcxMzYyMjM2OSwicGF0aCI6Ii85NzEzMDYzMi8zMjQxODI2NDUtMDQ4MTIzZjYtNzkwYy00ODg0LWE0MzktNGY0NmNjNWMwOGIzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA0MjAlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNDIwVDE0MTI0OVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWE4YzRjMzE5MWU0YzU0ZjUzNDNhNmU1NDkzNzFmNDI5ZTFlZjY1Njg4NTdhYjg1YmJjNTNjOTg4MWNlMTIwMWMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.lCPk4mw2RPeIvOpKbijYA5HbgpBgzXLZH0rtJP35WgU) Rimsort doesn't detect git on NixOS.

Downloaded the db and rules manually and tried to download a workshop mod, and it's just infinitely loading (this is via the Steam App)
In the console this popped up though
```[S_API] SteamAPI_Init(): Loaded '/home/binary/.local/share/Steam/linux64/steamclient.so' OK.
[S_API FAIL] SteamAPI_Init() failed; connect to global user failed.[S_API FAIL] Tried to access Steam interface SteamUser021 before SteamAPI_Init succeeded.
Received signal 11 SEGV_MAPERR 000000000000
#0 0x7f2acb284ce5 base::debug::CollectStackTrace()
#1 0x7f2acb26cf26 base::debug::StackTrace::StackTrace()
#2 0x7f2acb285169 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7f2b6056ff30 (/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5/lib/libc.so.6+0x3ff2f)
#4 0x7f2aaa08de16 <unknown>
#5 0x7f2b5d699052 ffi_call_unix64
#6 0x7f2b5d696ee5 ffi_call_int
#7 0x7f2b5d697ad8 ffi_call
#8 0x7f2b599e31cc _ctypes_callproc
#9 0x7f2b599e53c1 PyCFuncPtr_call
#10 0x7f2b60a016bd _PyObject_MakeTpCall.localalias
#11 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#12 0x7f2b60b2c0ca _PyEval_Vector
#13 0x7f2b60a4af65 _PyObject_FastCallDictTstate.localalias
#14 0x7f2b60a4b72d slot_tp_init
#15 0x7f2b609af557 type_call
#16 0x7f2b60a016bd _PyObject_MakeTpCall.localalias
#17 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#18 0x7f2b60b2c0ca _PyEval_Vector
#19 0x7f2b60a1bd0c map_next
#20 0x7f2b60a516c6 list_extend
#21 0x7f2b60a51a84 list_vectorcall
#22 0x7f2b60a5b0e3 PyObject_Vectorcall.localalias
#23 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#24 0x7f2b60b2c0ca _PyEval_Vector
#25 0x7f2b608fa98c _PyEval_EvalFrameDefault.localalias
#26 0x7f2b60b2c0ca _PyEval_Vector
#27 0x7f2b608fa98c _PyEval_EvalFrameDefault.localalias
#28 0x7f2b60b2c0ca _PyEval_Vector
#29 0x7f2b60a4aeb6 _PyObject_FastCallDictTstate.localalias
#30 0x7f2b60a4b72d slot_tp_init
#31 0x7f2b609af557 type_call
#32 0x7f2b60a016bd _PyObject_MakeTpCall.localalias
#33 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#34 0x7f2b60b2c0ca _PyEval_Vector
#35 0x7f2b60a4af65 _PyObject_FastCallDictTstate.localalias
#36 0x7f2b60a4b72d slot_tp_init
#37 0x7f2b609af557 type_call
#38 0x7f2b60a016bd _PyObject_MakeTpCall.localalias
#39 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#40 0x7f2b60b2c0ca _PyEval_Vector
#41 0x7f2b60a4ee88 method_vectorcall
#42 0x7f2b60a34778 _PyVectorcall_Call
#43 0x7f2b60b197bd partial_call
#44 0x7f2b60a016bd _PyObject_MakeTpCall.localalias
#45 0x7f2b60a5b0e3 PyObject_Vectorcall.localalias
#46 0x7f2b608f7c4c _PyEval_EvalFrameDefault.localalias
#47 0x7f2b60b2c0ca _PyEval_Vector
#48 0x7f2b60a4ef24 method_vectorcall
#49 0x7f2b5eaad42f (/nix/store/ib1nrcn38z0p16ar3fx52ah8g68m725c-pyside6-6.7.0/lib/python3.11/site-packages/PySide6/QtCore.abi3.so+0x2ad42e)
#50 0x7f2b5e32cde1 QThreadPrivate::start()
#51 0x7f2b605be272 start_thread
#52 0x7f2b60639dcc __clone3
  r8: 0000000000000000  r9: 0000000000000001 r10: 0000000000000000 r11: 0000000000000293
 r12: 00007f2a773fe690 r13: 0000000000000000 r14: 00007f2a773fe690 r15: 00007f2a773fe600
  di: 00007f2aaa0ec760  si: 0000000000000000  bp: 00007f2a773fe480  bx: 00007f2a773fe600
  dx: 0000000000000000  ax: 0000000000000000  cx: 0000000000000000  sp: 00007f2a773fe470
  ip: 00007f2aaa08de16 efl: 0000000000010206 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]

```
