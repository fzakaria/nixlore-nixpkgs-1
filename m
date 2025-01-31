From: "sleepppwalker" <sleepppwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: can't run games with Proton. Mesa/NVK
Date: Fri, 31 Jan 2025 06:35:47 +0000
Message-ID: <378209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378209
X-GitHub-Login: sleepppwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Steam running from the '.desktop' file doesn't launch any games. However, when I launch Steam from the command line, it works fine.

This only happens on NixOS...

### Steps to reproduce

1. Run Steam from the '.desktop' file.
2. Launch the game.
3. Wait for the crash.

### Expected behaviour

Obviously, the game should launch. In my example, I'm using BattleBit Remastered, which worked and continues to work when launching Steam through the command line.

### Screenshots

Better!!! VIDEO!!!

https://youtu.be/4nOFunhJd74

### Relevant log output
```console
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:22 uwu kwin_wayland[1354]: kwin_scene_opengl: 0x3: GL_INVALID_OPERATION in glDrawBuffers(unsupported buffer GL_BACK_LEFT)
янв 31 14:58:25 uwu kwin_wayland[1354]: kf.windowsystem: static bool KX11Extras::mapViewport() may only be used on X11
янв 31 14:58:30 uwu kwin_wayland[1354]: kf.windowsystem: static bool KX11Extras::mapViewport() may only be used on X11
янв 31 14:58:33 uwu steam[1959]: pressure-vessel-wrap[7020]: W: Found more than one possible libdrm data directory from provider
янв 31 14:58:35 uwu steam[1959]: setlocale "ru_RU.UTF-8": No such file or directory
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-locale-gen: Missing locale ru_RU.UTF-8 (found in $LC_ADDRESS)
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-locale-gen: Generating locale ru_RU.UTF-8...
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-locale-gen: Generated locale ru_RU.UTF-8 successfully
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-locale-gen: Generating locale en_US.UTF-8...
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-locale-gen: Generated locale en_US.UTF-8 successfully
янв 31 14:58:35 uwu steam[1959]: pressure-vessel-adverb[7131]: W: Container startup will be faster if missing locales are created at OS level
янв 31 14:58:35 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:35 uwu steam[1959]: fsync: up and running.
янв 31 14:58:35 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:35 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:35 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:35 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:36 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:37 uwu steam[1959]: chdir "/home/kowasu/.local/share/Steam/steamapps/common/BattleBit Remastered"
янв 31 14:58:37 uwu steam[1959]: ERROR: ld.so: object '/home/kowasu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
янв 31 14:58:37 uwu steam[1959]: ERROR: ld.so: object '/home/kowasu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
янв 31 14:58:37 uwu steam[1959]: ERROR: ld.so: object '/home/kowasu/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
янв 31 14:58:37 uwu steam[1959]: ERROR: ld.so: object '/home/kowasu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
янв 31 14:58:37 uwu steam[1959]: ERROR: ld.so: object '/home/kowasu/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
янв 31 14:58:37 uwu steam[1959]: Game Recording - would start recording game 671860, but recording for this game is disabled
янв 31 14:58:37 uwu steam[1959]: Adding process 7242 for gameID 671860
янв 31 14:58:37 uwu steam[1959]: Adding process 7243 for gameID 671860
янв 31 14:58:37 uwu steam[1959]: Adding process 7244 for gameID 671860
янв 31 14:58:38 uwu steam[1959]: pressure-vessel-wrap[7243]: W: Found more than one possible libdrm data directory from provider
янв 31 14:58:40 uwu steam[1959]: setlocale "ru_RU.UTF-8": No such file or directory
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-locale-gen: Missing locale ru_RU.UTF-8 (found in $LC_ADDRESS)
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-locale-gen: Generating locale ru_RU.UTF-8...
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-locale-gen: Generated locale ru_RU.UTF-8 successfully
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-locale-gen: Generating locale en_US.UTF-8...
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-locale-gen: Generated locale en_US.UTF-8 successfully
янв 31 14:58:40 uwu steam[1959]: pressure-vessel-adverb[7354]: W: Container startup will be faster if missing locales are created at OS level
янв 31 14:58:40 uwu steam[1959]: Adding process 7386 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:40 uwu steam[1959]: fsync: up and running.
янв 31 14:58:40 uwu steam[1959]: Adding process 7387 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: Adding process 7388 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:40 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:40 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:40 uwu steam[1959]: Adding process 7389 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: Adding process 7392 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:40 uwu steam[1959]: Adding process 7394 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: Adding process 7397 for gameID 671860
янв 31 14:58:40 uwu steam[1959]: Adding process 7407 for gameID 671860
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:41 uwu steam[1959]: Adding process 7420 for gameID 671860
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:41 uwu steam[1959]: Adding process 7426 for gameID 671860
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:41 uwu steam[1959]: Adding process 7443 for gameID 671860
янв 31 14:58:41 uwu steam[1959]: Setting breakpad minidump AppID = 671860
янв 31 14:58:41 uwu steam[1959]: Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198368193760 [API loaded no]
янв 31 14:58:41 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:42 uwu steam[1959]: Adding process 7460 for gameID 671860
янв 31 14:58:42 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:42 uwu steam[1959]: Adding process 7465 for gameID 671860
янв 31 14:58:42 uwu kwin_wayland[1354]: kf.windowsystem: static bool KX11Extras::mapViewport() may only be used on X11
янв 31 14:58:42 uwu steam[1959]: 01/31 14:58:42 minidumps folder is set to /tmp/dumps
янв 31 14:58:42 uwu steam[1959]: 01/31 14:58:42 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20250128005041)/tid(7491)
янв 31 14:58:42 uwu steam[1959]: 01/31 14:58:42 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(7491)
янв 31 14:58:43 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:44 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:58:45 uwu kwin_wayland[1354]: kf.windowsystem: static bool KX11Extras::mapViewport() may only be used on X11
янв 31 14:58:46 uwu steam[1959]: (process:7491): GLib-GObject-CRITICAL **: 14:58:46.975: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
янв 31 14:58:50 uwu obs[7596]: /run/current-system/sw/bin/xdg-screensaver: line 662: xset: command not found
янв 31 14:58:57 uwu steam[1959]: reaping pid: 7491 -- gameoverlayui
янв 31 14:58:58 uwu steam[1959]: 01/31 14:58:58 minidumps folder is set to /tmp/dumps
янв 31 14:58:58 uwu steam[1959]: 01/31 14:58:58 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20250128005041)/tid(7619)
янв 31 14:58:58 uwu steam[1959]: 01/31 14:58:58 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(7619)
янв 31 14:58:59 uwu systemd-coredump[7639]: Process 7496 (BattleBit.exe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
янв 31 14:58:59 uwu systemd[1]: Started Process Core Dump (PID 7639/UID 0).
янв 31 14:58:59 uwu systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
янв 31 14:58:59 uwu systemd-coredump[7640]: Removed old coredump core.ItTakesTwo\x2eexe.1000.394d385f771b44e1b86ab771497c7d68.36136.1738301140000000.zst.
янв 31 14:58:59 uwu systemd-coredump[7640]: Removed old coredump core.BattleBit\x2eexe.1000.7b2c1c08ed474274ba4e942ab20d47e0.3556.1738301305000000.zst.
янв 31 14:59:00 uwu drkonqi-coredump-processor[7641]: Entry doesn't look like a dump. This may have been a vaccum run. Nothing to process.
янв 31 14:59:00 uwu drkonqi-coredump-processor[7641]: Entry doesn't look like a dump. This may have been a vaccum run. Nothing to process.
янв 31 14:59:04 uwu steam[1959]: (process:7619): GLib-GObject-CRITICAL **: 14:59:04.336: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
янв 31 14:59:04 uwu steam[1959]: 01/31 14:59:04 minidumps folder is set to /tmp/dumps
янв 31 14:59:04 uwu steam[1959]: 01/31 14:59:04 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20250128005041)/tid(7644)
янв 31 14:59:04 uwu steam[1959]: 01/31 14:59:04 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(7644)
янв 31 14:59:07 uwu systemd-coredump[7640]: [🡕] Process 7496 (BattleBit.exe) of user 1000 dumped core.
                                               
                                               Module [dso] without build-id.
                                               Module [dso] without build-id.
                                               Stack trace of thread 7629:
                                               #0  0x00007f9290abac5a n/a (n/a + 0x0)
                                               #1  0x00007f9290abc9e1 n/a (n/a + 0x0)
                                               #2  0x00007f9290840a70 n/a (n/a + 0x0)
                                               ELF object binary architecture: AMD x86-64
янв 31 14:59:07 uwu systemd[1]: systemd-coredump@3-7639-0.service: Deactivated successfully.
янв 31 14:59:07 uwu systemd[1]: systemd-coredump@3-7639-0.service: Consumed 7.512s CPU time, 2.3G memory peak, 16K read from disk, 1.2G written to disk.
янв 31 14:59:07 uwu drkonqi-coredump-processor[7641]: "/home/kowasu/.local/share/Steam/steamapps/common/Proton 9.0 (Beta)/files/bin/wine64-preloader" 7496 "/var/lib/systemd/coredump/core.BattleBit\\x2eexe.1000.6e9528bd2ec14b0ba21c6ec42>
янв 31 14:59:07 uwu systemd[1302]: Started Launch DrKonqi for a systemd-coredump crash (PID 7641/UID 0).
янв 31 14:59:07 uwu drkonqi-coredump-launcher[7654]: Unable to find file for pid 7496 expected at "kcrash-metadata/wine64-preloader.6e9528bd2ec14b0ba21c6ec42a567a33.7496.ini"
янв 31 14:59:07 uwu drkonqi-coredump-launcher[7654]: Nothing handled the dump :O
янв 31 14:59:07 uwu systemd[1]: drkonqi-coredump-processor@3-7639-0.service: Deactivated successfully.
янв 31 14:59:07 uwu steam[1959]: wine: using kernel write watches, use_kernel_writewatch 1.
янв 31 14:59:08 uwu steam[1959]: pid 7390 != 7389, skipping destruction (fork without exec?)
янв 31 14:59:08 uwu steam[1959]: Game Recording - game stopped [gameid=671860]
янв 31 14:59:08 uwu steam[1959]: Removing process 7465 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7460 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7443 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7426 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7420 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7407 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7397 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7394 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7392 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7389 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7388 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7387 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7386 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7244 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7243 for gameID 671860
янв 31 14:59:08 uwu steam[1959]: Removing process 7242 for gameID 671860
янв 31 14:59:09 uwu steam[1959]: (process:7644): GLib-GObject-CRITICAL **: 14:59:09.882: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
янв 31 14:59:14 uwu steam[1959]: reaping pid: 7619 -- gameoverlayui
янв 31 14:59:17 uwu steam[1959]: Removing HIDAPI device 'OBINS
янв 31 14:59:17 uwu steam[1959]: AnnePro2' VID 0x04d9, PID 0xa293, bluetooth 0, version 256, serial 00000000000000000000000000000000, interface 3, interface_class 0, interface_subclass 0, interface_protocol 0, usage page 0x0001, usage >
янв 31 14:59:17 uwu systemd[1302]: Started Konsole - Terminal.
янв 31 14:59:17 uwu systemd[1302]: Started app-org.kde.konsole-7688.scope.
янв 31 14:59:18 uwu steam[1959]: [2025-01-31 14:59:18] Shutdown
```
### Additional context

[steam-671860.log](https://github.com/user-attachments/files/18613857/steam-671860.log)

**& dmesg**
```
[  125.385119] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  125.385131] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  126.393132] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  126.393144] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  151.638115] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  151.638128] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  152.647240] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  152.647249] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  503.990088] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  503.990102] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  505.000209] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  505.000219] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  513.079152] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  513.079161] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  514.088195] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  514.088204] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  545.390145] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  545.390154] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  546.399178] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  546.399187] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  554.478183] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  554.478192] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  555.489142] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  555.489154] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  718.077141] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  718.077151] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  719.086159] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  719.086169] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  816.067202] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q71.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  816.067216] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q71 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  817.075256] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  817.075272] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  825.904526] .dolphin-wrappe[11088]: segfault at 0 ip 00007f47a1566d06 sp 00007fff5665a440 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f47a1549000+29000] likely on CPU 4 (core 0, socket 0)
[  825.904546] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  830.657030] .dolphin-wrappe[11380]: segfault at 0 ip 00007f42f464ad06 sp 00007fff97680710 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f42f462d000+29000] likely on CPU 3 (core 3, socket 0)
[  830.657042] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  830.873272] .dolphin-wrappe[11401]: segfault at 0 ip 00007f085adbbd06 sp 00007ffd1e0468c0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f085ad9e000+29000] likely on CPU 5 (core 1, socket 0)
[  830.873284] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  830.883875] .dolphin-wrappe[11421]: segfault at 0 ip 00007f93327ccd06 sp 00007ffc0bab3330 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f93327af000+29000] likely on CPU 5 (core 1, socket 0)
[  830.883888] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  831.136358] .dolphin-wrappe[11441]: segfault at 0 ip 00007faabc1ccd06 sp 00007ffd4fd2dfd0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7faabc1af000+29000] likely on CPU 0 (core 0, socket 0)
[  831.136372] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  832.344880] .dolphin-wrappe[11576]: segfault at 0 ip 00007f9624bccd06 sp 00007ffcfaf864c0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f9624baf000+29000] likely on CPU 0 (core 0, socket 0)
[  832.344893] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  832.622189] .dolphin-wrappe[11604]: segfault at 0 ip 00007f921d561d06 sp 00007ffe0edb3540 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f921d544000+29000] likely on CPU 4 (core 0, socket 0)
[  832.622201] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  832.793260] .dolphin-wrappe[11655]: segfault at 0 ip 00007fc3ae063d06 sp 00007ffcfdd328e0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7fc3ae046000+29000] likely on CPU 2 (core 2, socket 0)
[  832.793274] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  833.092176] .dolphin-wrappe[11707]: segfault at 0 ip 00007f4173dccd06 sp 00007ffde48c6680 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f4173daf000+29000] likely on CPU 4 (core 0, socket 0)
[  833.092190] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  833.131953] .dolphin-wrappe[11730]: segfault at 0 ip 00007f707739cd06 sp 00007fff2d344f00 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f707737f000+29000] likely on CPU 0 (core 0, socket 0)
[  833.131967] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  833.242171] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q71.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  833.242184] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q71 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  833.452897] .dolphin-wrappe[11780]: segfault at 0 ip 00007f7807918d06 sp 00007ffc89b5cf30 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f78078fb000+29000] likely on CPU 2 (core 2, socket 0)
[  833.452909] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  833.533465] .dolphin-wrappe[11790]: segfault at 0 ip 00007f208e1ccd06 sp 00007ffef5948ca0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f208e1af000+29000] likely on CPU 2 (core 2, socket 0)
[  833.533481] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  833.989227] .dolphin-wrappe[11893]: segfault at 0 ip 00007f3ce0aead06 sp 00007ffce10f1f90 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f3ce0acd000+29000] likely on CPU 5 (core 1, socket 0)
[  833.989240] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  834.139836] .dolphin-wrappe[11902]: segfault at 0 ip 00007f26f91ccd06 sp 00007ffdc4bb1bc0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7f26f91af000+29000] likely on CPU 2 (core 2, socket 0)
[  834.139848] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[  835.264154] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  835.264162] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  916.099188] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[  916.099204] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[  917.111146] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[  917.111155] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1661.682497] show_signal_msg: 1 callbacks suppressed
[ 1661.682502] .dolphin-wrappe[14405]: segfault at 0 ip 00007fb2a0aead06 sp 00007ffd44055df0 error 4 in libEGL_mesa.so.0.0.0[2ed06,7fb2a0acd000+29000] likely on CPU 4 (core 0, socket 0)
[ 1661.682511] Code: c7 44 24 58 00 00 00 00 c7 44 24 28 01 00 00 00 48 8b 12 48 89 4c 24 20 48 83 ba 68 01 00 00 00 0f 84 de 02 00 00 49 8b 7f 40 <48> 8b 17 48 83 ba 68 01 00 00 00 74 0a b8 01 00 00 00 4c 8d 4c 24
[ 1723.275167] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 1723.275178] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1724.284183] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 1724.284193] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1762.675177] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 1762.675188] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1763.685191] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 1763.685204] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1767.726184] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 1767.726193] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1768.737225] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 1768.737238] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1922.338170] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 1922.338179] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 1923.350238] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 1923.350247] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 2001.166185] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 2001.166194] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 2002.179270] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 2002.179286] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 2009.251175] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q70.SEN1], AE_NOT_FOUND (20240827/psargs-332)
[ 2009.251184] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q70 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
[ 2010.262186] ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.LPCB.EC0._Q73.IETM], AE_NOT_FOUND (20240827/psargs-332)
[ 2010.262195] ACPI Error: Aborting method \_SB.PCI0.LPCB.EC0._Q73 due to previous error (AE_NOT_FOUND) (20240827/psparse-529)
```
### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05beta745286.9d3ae807ebd2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378209
