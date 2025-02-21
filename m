From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.applet-window-buttons6 can't be built
Date: Fri, 21 Feb 2025 00:32:57 +0000
Message-ID: <382742.c2673036128@nixpkgs.nixlore.dev>
In-Reply-To: <382742@nixpkgs.nixlore.dev>
References: <382742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382742#issuecomment-2673036128
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@denisfalqueto  For some reason I get the below when attempting to use that workaround :(

```
applet-window-buttons6-0.13.0> Running phase: qtPreHook
applet-window-buttons6-0.13.0> Running phase: unpackPhase
applet-window-buttons6-0.13.0> unpacking source archive /nix/store/vhr9qf6r9gxlxb533i0nyfd5n2akx3vh-source
applet-window-buttons6-0.13.0> source root is source
applet-window-buttons6-0.13.0> Running phase: patchPhase
applet-window-buttons6-0.13.0> applying patch /nix/store/h94ydaw3gpn8nv0jjpkr0n557fwrvwjy-e27cd7559581e84b559a5da2c7bc6ea5a3f5bf15.patch
applet-window-buttons6-0.13.0> patching file CHANGELOG.md
applet-window-buttons6-0.13.0> patching file CMakeLists.txt
applet-window-buttons6-0.13.0> patching file libappletdecoration/CMakeLists.txt
applet-window-buttons6-0.13.0> patching file libappletdecoration/appletdecorationplugin.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/buttonsmodel.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/buttonsmodel.h
applet-window-buttons6-0.13.0> patching file libappletdecoration/config-decoration.h.cmake
applet-window-buttons6-0.13.0> patching file libappletdecoration/decorationpalette.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/decorationpalette.h
applet-window-buttons6-0.13.0> patching file libappletdecoration/decorationsmodel.cpp
applet-window-buttons6-0.13.0> Hunk #3 succeeded at 172 (offset 4 lines).
applet-window-buttons6-0.13.0> Hunk #4 succeeded at 188 (offset 4 lines).
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewbridge.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewbridge.h
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewbutton.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewbutton.h
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewclient.cpp
applet-window-buttons6-0.13.0> Hunk #5 FAILED at 375.
applet-window-buttons6-0.13.0> 1 out of 5 hunks FAILED -- saving rejects to file libappletdecoration/previewclient.cpp.rej
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewclient.h
applet-window-buttons6-0.13.0> Hunk #4 FAILED at 105.
applet-window-buttons6-0.13.0> Hunk #5 succeeded at 219 (offset 8 lines).
applet-window-buttons6-0.13.0> 1 out of 5 hunks FAILED -- saving rejects to file libappletdecoration/previewclient.h.rej
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewsettings.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewsettings.h
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewshareddecoration.cpp
applet-window-buttons6-0.13.0> patching file libappletdecoration/previewshareddecoration.h
```
