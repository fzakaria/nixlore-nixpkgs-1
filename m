From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams.sdl needs maintainers
Date: Thu, 08 May 2025 13:24:44 +0000
Message-ID: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that no one yet have stepped up to run the SDL team made by @AndersonTorres in https://github.com/NixOS/nixpkgs/pull/308379 and I totally understand why, considering how daunting it is to adopt so many load bearing packages in one go! Recently however I've seen some amazing work by @LordGrimmauld, @marcin-serwin and various other contributors, and I think the SDL ecosystem in nixpkgs currently is in a good place with the recent SDL1 drop and sdl2-compat+sdl3 migrations. As such I'd be willing to join the team provided i won't be running it alone. To this end I'll ping a bunch of contributors whom I really hope would be interested.

I'll initially ping the ones previously mentioned in addition to the maintainers of
akkuPackages.sdl2, akkuPackages.sdl2-image, akkuPackages.sdl2-mixer, akkuPackages.sdl2-obj, chickenPackages_5.chickenEggs.sdl2, chickenPackages_5.chickenEggs.sdl2-image, chickenPackages_5.chickenEggs.sdl2-ttf, chickenPackages_5.chickenEggs.sdl-base, guile-sdl2, guile-sdl, libwtk-sdl2, ocamlPackages.tsdl, ocamlPackages.tsdl-image, ocamlPackages.tsdl-mixer, ocamlPackages.tsdl-ttf, perl540Packages.SDL, perl538Packages.SDL, python313Packages.pygame, python313Packages.pygame-ce, python313Packages.pygame-sdl2, python313Packages.pysdl2, sbclPackages.sdl2, sdl3, sdl3-image, sdl3-ttf, SDL2_classic, SDL2_classic_image, SDL2_classic_mixer_2_0, SDL2_classic_mixer, SDL2_classic_ttf, sdl2-compat, SDL2_gfx, SDL2, SDL2_image, SDL2_mixer_2_0, SDL2_mixer, SDL2_net, SDL2_Pango, SDL2_sound, SDL2_ttf, SDL_audiolib, SDL_compat, SDL_gfx, SDL, SDL_image, SDL_mixer, SDL_net, SDL_Pango, SDL_sixel, SDL_sound, SDL_stretch, SDL_ttf:

* [ ] @AndersonTorres
* [ ] @7c6f434c
* [ ] @chai-yuan
* [ ] @doronbehar
* [ ] @emilytrau
* [ ] @Emin017
* [x] @EvysGarden
* [ ] @getchoo
* [ ] @hraban
* [x] @LordGrimmauld
* [ ] @lukego
* [x] @marcin-serwin
* [ ] @nadiaholmquist
* [ ] @nagy
* [x] @pbsds
* [ ] @peterhoeg
* [ ] @pmiddend
* [ ] @puckipedia
* [ ] @rardiol
* [ ] @seppeljordan
* [ ] @Uthar
* [ ] @vyp
* [x] @jansol

By joining the team I don't expect you to be on top of everything all the time at short notice, we are volunteers after all! I do hope however that you'd be willing help pool your domain knowledge with the rest of the team should any SDL related issues surface, or help testing a bump every now and then.

Declining is perfectly okay. Anyone not already mentioned are also welcome to join :)

### todo list:

* [x] Decide on (hopefully more than 5) members, or alternatively abort
* [x] Add members to `lib.teams.sdl`
* [x] Add `lib.teams.sdl` to `meta.teams` for relevant packages the team is willing to maintain
* [x] Create a SDL matrix chat room
* [x] Create a `@nixos/SDL` [github team](https://github.com/orgs/NixOS/teams/?query=)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405245
