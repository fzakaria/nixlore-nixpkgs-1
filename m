From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_libremidi_4.2.4_=E2=86=92_4.4.0?=
Date: Wed, 06 Mar 2024 19:54:48 +0000
Message-ID: <287254.c1981676719@nixpkgs.nixlore.dev>
In-Reply-To: <287254@nixpkgs.nixlore.dev>
References: <287254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287254#issuecomment-1981676719
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package seems to be broken on latest nixos-unstable, and by extension breaks [Scene Switcher](https://github.com/NixOS/nixpkgs/blob/17479b5498b28b19edff14b482afe6faca636c89/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix#L21), a fairly popular OBS plugin.

build log: [libremidi-failure.txt](https://github.com/NixOS/nixpkgs/files/14514730/libremidi-failure.txt)

I overrode the package to 4.4.0 and it builds just fine.

4.5.0 has been released, but it looks like it depends on this unpackaged dependency: https://github.com/cameron314/readerwriterqueue
