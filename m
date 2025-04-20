From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Sun, 20 Apr 2025 15:51:59 +0000
Message-ID: <399714.c2817230876@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2817230876
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue after updating. Can't even open `winecfg`

sample logs
```
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0048), starting debugger...
wine: Unhandled page fault on write access to 000000014001FB38 at address 00006FFFFFF55318 (thread 0050), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice1" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"MountMgr" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0080), starting debugger...
^C003c:err:service:process_send_start_message service L"Eventlog" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"Eventlog" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0098), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice2" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"SharedGpuResources" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 00b0), starting debugger...
00c0:err:seh:user_callback_handler ignoring exception c0000005
00c0:err:seh:user_callback_handler ignoring exception c0000005
00c0:err:seh:user_callback_handler ignoring exception c0000005
00c0:err:seh:user_callback_handler ignoring exception c0000005
00b8:fixme:dbghelp:elf_search_auxv can't find symbol in module
00b8:fixme:dbghelp:elf_search_auxv can't find symbol in module
00c0:err:seh:user_callback_handler ignoring exception c0000005
003c:err:service:process_send_start_message service L"PlugPlay" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"PlugPlay" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 00cc), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice3" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"nsiproxy" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 00e4), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice4" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"NDIS" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 00fc), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice5" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"winebus" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 0114), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice6" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"wineusb" failed to start: 1053
wine: Unhandled page fault on write access to 00006FFFFFC4F568 at address 00006FFFFFF55318 (thread 012c), starting debugger...
003c:err:service:process_send_start_message service L"Winedevice7" failed to start
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"winebth" failed to start: 1053
wine: Unhandled page fault on write access to 0000000140020928 at address 00006FFFFFF55318 (thread 002c), starting debugger...
0024:err:environ:run_wineboot boot event wait timed out
0154:fixme:console:default_ctrl_handler Terminating process 20 on event 0
```
