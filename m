From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doomretro: 5.4 -> 5.5.1
Date: Thu, 15 Aug 2024 05:49:20 +0000
Message-ID: <334752.c2290701468@nixpkgs.nixlore.dev>
In-Reply-To: <334752@nixpkgs.nixlore.dev>
References: <334752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334752#issuecomment-2290701468
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334752` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- doomretro

Logs:
```
 37%] Building C object CMakeFiles/doomretro.dir/src/m_font.c.o
/tmp/nix-build-doomretro-5.5.1.drv-0/source/src/m_config.c:608:25: error: use of undeclared identi>
    { "adaptive",       vid_vsync_adaptive,    VSYNCVALUEALIAS     },
                        ^
[ 38%] Building C object CMakeFiles/doomretro.dir/src/m_menu.c.o
```
