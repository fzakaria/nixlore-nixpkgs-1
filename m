From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2: 2.30.5 -> 2.30.6
Date: Thu, 08 Aug 2024 23:09:20 +0000
Message-ID: <332071.c2276862849@nixpkgs.nixlore.dev>
In-Reply-To: <332071@nixpkgs.nixlore.dev>
References: <332071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332071#issuecomment-2276862849
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these succeeded on `x86_64-linux`

```
nom build github:NixOS/nixpkgs/refs/pull/332071/head#jazz2
nom build github:NixOS/nixpkgs/refs/pull/332071/head#guile-sdl2
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_ttf
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_net
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_gfx
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_sound
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_mixer
nom build github:NixOS/nixpkgs/refs/pull/332071/head#SDL2_image
nom build github:NixOS/nixpkgs/refs/pull/332071/head#python3Packages.pygame
nom build github:NixOS/nixpkgs/refs/pull/332071/head#python3Packages.pygame-ce
nom build github:NixOS/nixpkgs/refs/pull/332071/head#python3Packages.pygame-sdl2
```
