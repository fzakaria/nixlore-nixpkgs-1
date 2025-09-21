From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Sun, 21 Sep 2025 09:36:30 +0000
Message-ID: <364796.c3315877956@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3315877956
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failed to build the package

```
       > utils.xbox.pcm:(.text+0xb0b): undefined reference to `memcpy.inline'
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: utils.xbox.pcm:(.text+0xb10): undefined reference to `memcpy.inline'
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: utils.xbox.pcm:(.text+0xb15): undefined reference to `memcpy.inline'
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: utils.xbox.pcm:(.text+0xb1a): undefined reference to `memcpy.inline'
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: utils.xbox.pcm:(.text+0xb1f): undefined reference to `memcpy.inline'
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: CMakeFiles/redumper.dir/utils/xbox.ixx.o:utils.xbox.pcm:(.text+0xb24): more undefined references to `memcpy.inline' follow
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > ninja: build stopped: subcommand failed.
```
