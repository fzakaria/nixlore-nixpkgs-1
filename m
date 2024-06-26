From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.16 -> 0.5.17
Date: Wed, 26 Jun 2024 09:03:59 +0000
Message-ID: <314682.c2191189107@nixpkgs.nixlore.dev>
In-Reply-To: <314682@nixpkgs.nixlore.dev>
References: <314682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314682#issuecomment-2191189107
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been running Lutris from this branch for 2 weeks, no problems. Looks good to merge.

 @michaelBelsanti Can your Epic be installed properly?
 There seems to be an error on my side, but I don't quite understand what the specific problem is.

OUTPUT of installation
```
lutris-wrapper: /home/jacky/.local/share/lutris/runtime/winetricks/winetricks
Started initial process 921904 from /home/jacky/.local/share/lutris/runtime/winetricks/winetricks --unattended corefonts
Start monitoring process.
------------------------------------------------------
warning: You are running winetricks-20230212-next, latest upstream is winetricks-20240105!
------------------------------------------------------
------------------------------------------------------
warning: You should update using your distribution's package manager, --self-update, or manually.
------------------------------------------------------
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20230212-next - sha256sum: 2d7770aa1f49f42ad9dafb092110dbf49fa6581738f6b80488cf0d7f59b2de72 with wine-8.0-3001-g39021e609a2 (Staging) and WINEARCH=win64
Executing w_do_call corefonts
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Executing load_corefonts 
Executing w_do_call andale
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Executing load_andale 
grep: 警告：/ 前有多余的 Executing cabextract -q -d /home/jacky/Games/epic-games-store/dosdevices/c:/windows/temp /home/jacky/.cache/winetricks/corefonts/andale32.exe
------------------------------------------------------
warning: Running /home/jacky/.local/share/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wineserver -w. This will hang until all wine processes in prefix=/home/jacky/Games/epic-games-store terminate
------------------------------------------------------
Executing /home/jacky/.local/share/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wine C:\windows\syswow64
egedit.exe /S C:\windows\Temp\_register-font.reg
fsync: up and running.
wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
wine: failed to open C:\windows\syswow64
egedit.exe: c0000135
------------------------------------------------------
warning: Note: command /home/jacky/.local/share/lutris/runners/wine/wine-ge-8-26-x86_64/bin/wine C:\windows\syswow64
egedit.exe /S C:\windows\Temp\_register-font.reg returned status 53. Aborting.
------------------------------------------------------
Monitored process exited.
Initial process has exited (return code: 256)
Exit with return code 256
```
