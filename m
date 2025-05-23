From: "JustNoon" <JustNoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlykey: fails to launch on x86_64 linux
Date: Fri, 23 May 2025 13:14:08 +0000
Message-ID: <386751.c2904385961@nixpkgs.nixlore.dev>
In-Reply-To: <386751@nixpkgs.nixlore.dev>
References: <386751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386751#issuecomment-2904385961
X-GitHub-Login: JustNoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bog standard KDE Wayland on Unstable, same issue.
```
May 23 08:09:06 MB-002-19 kwin_wayland[1420]: qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
May 23 08:09:06 MB-002-19 kwin_wayland[1420]: qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
May 23 08:09:06 MB-002-19 plasmashell[1580]: qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
May 23 08:09:06 MB-002-19 plasmashell[1580]: qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
May 23 08:09:06 MB-002-19 systemd[1367]: Started OnlyKey - OnlyKey.
May 23 08:09:06 MB-002-19 plasmashell[1580]: qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
May 23 08:09:06 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31248]: [0523/080906.540243:ERROR:elf_dynamic_array_reader.h(64)] tag not found
May 23 08:09:06 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31248]: [0523/080906.540480:ERROR:process_memory_range.cc(75)] read out of range
May 23 08:09:06 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31248]: [0523/080906.540501:ERROR:process_memory_range.cc(75)] read out of range
May 23 08:09:06 MB-002-19 kwin_wayland[1420]: kf.windowsystem: static bool KX11Extras::mapViewport() may only be used on X11
May 23 08:09:07 MB-002-19 kded6[1540]: Registering ":1.147/StatusNotifierItem" to system tray
May 23 08:09:10 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31275]: [31275:31275:0523/080910.796555:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
May 23 08:09:10 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31275]: [31275:31275:0523/080910.848704:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
May 23 08:09:10 MB-002-19 cznw0bqsgr1mqqbdnzsn8rwbsm59qlys-OnlyKey-starter-5.5.0[31275]: [31275:31275:0523/080910.858163:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
