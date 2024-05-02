From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_net: adopt and refactor
Date: Thu, 02 May 2024 20:13:06 +0000
Message-ID: <308360.c2091473246@nixpkgs.nixlore.dev>
In-Reply-To: <308360@nixpkgs.nixlore.dev>
References: <308360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308360#issuecomment-2091473246
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- manaplus

  27 packages built:

- SDL2_net
- SDL2_net.dev
- alephone
- alephone.icons
- blobwars
- cadzinho
- chocolate-doom
- chocolate-doom.man
- crispy-doom
- dosbox-staging
- dosbox-x
- ecwolf
- eternity
- hedgewars
- jumpnbump
- lzwolf
- maelstrom
- mednafen
- mednafen.doc
- mednaffe
- opentyrian
- prboom-plus
- rocksndiamonds
- shipwright
- supermodel
- ultrastardx
- wesnoth (wesnoth-dev)

`manaplus` errors with:
> checking for SDL_Init in -lSDL2... no
> configure: error:  *** Unable to find SDL2 library (http://www.libsdl.org/)
