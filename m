From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Wed, 14 May 2025 13:30:38 +0000
Message-ID: <405245.c2880260244@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2880260244
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A week has passed, and I'm happy with the turnout! What packages do we want the team to adopt?

Current packages with `lib.teams.sdl` in `meta.teams` _(determined with a `nix-env ... --meta --json | gron | grep '"SDL"'`)_:

* SDL 
* SDL2_Pango
* SDL2_classic
* SDL2_classic_image
* SDL2_classic_mixer
* SDL2_classic_mixer_2_0
* SDL2_classic_ttf
* SDL2_gfx
* SDL2_image
* SDL2_mixer
* SDL2_mixer_2_0
* SDL2_net
* SDL2_ttf
* SDL_Pango
* SDL_audiolib
* SDL_compat
* SDL_gfx
* SDL_image
* SDL_mixer
* SDL_net
* SDL_sixel
* SDL_sound
* SDL_stretch
* SDL_ttf
* guile-sdl

EDIT: consensus now tracked with checkboxes

Packages I propose we drop maintenance of:

* [ ] guile-sdl _(if we keep maintaining it, it makes sense to also adopt guile-sdl2)_
* [ ] SDL_sixel
* [ ] SDL_stretch
* [x] EDIT: SDL_audiolib

Candidates I propose we adopt:

* [x] SDL2 (sdl2-compat)
* [ ] SDL2_sound
* [x] sdl3
* [x] sdl3-image
* [x] sdl3-ttf
* [ ] python3Packages.pysdl3 (https://github.com/NixOS/nixpkgs/pull/405753)
* [ ] python3Packages.pygame

EDIT: Packages to phase out and drop from nixpkgs:

* [x] SDL2_mixer_2_0
* [x] SDL2_classic_mixer_2_0

Does this look ok? Any addition, removals or changes?
