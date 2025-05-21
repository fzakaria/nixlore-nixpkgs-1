From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: q2pro: fails to create SDL window
Date: Wed, 21 May 2025 18:50:31 +0000
Message-ID: <407056.c2898916562@nixpkgs.nixlore.dev>
In-Reply-To: <407056@nixpkgs.nixlore.dev>
References: <407056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407056#issuecomment-2898916562
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin I've tried that also, unfortunately, it doesn't provide any additional relevant information:
```
------- FS_Init -------
Current search path:
/Users/carlossless/.q2pro/baseq2/pak3.pkz (118 files)
/Users/carlossless/.q2pro/baseq2/pak2.pak (2 files)
/Users/carlossless/.q2pro/baseq2/pak1.pak (279 files)
/Users/carlossless/.q2pro/baseq2/pak0.pak (1106 files)
/Users/carlossless/.q2pro/baseq2
/nix/store/pnr65lyz6gd39cdn87s2yimi9w19733z-q2pro-0-unstable-2025-05-03/share/q2pro/baseq2
1387 files in PAK files
118 files in PKZ files
-----------------------
Execing default.cfg
Execing links.cfg
Execing config.cfg
------- R_Init -------
Using video driver: sdl
]2025-05-21 20:48:58.017 q2pro-unwrapped[98586:5451453] INFO: App name: SDL Application
2025-05-21 20:48:58.017 q2pro-unwrapped[98586:5451453] INFO: App version: <unspecified>
2025-05-21 20:48:58.017 q2pro-unwrapped[98586:5451453] INFO: App ID: <unspecified>
2025-05-21 20:48:58.017 q2pro-unwrapped[98586:5451453] INFO: SDL revision: SDL3-3.2.12-GIT-NOTFOUND
Couldn't create SDL window: Invalid window
Falling back to failsafe config
Couldn't create SDL window: Invalid window
********************
FATAL: Couldn't initialize refresh: Couldn't create SDL window: Invalid window
********************
```
