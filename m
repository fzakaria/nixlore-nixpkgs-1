From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: fix build on Darwin
Date: Fri, 09 May 2025 05:20:18 +0000
Message-ID: <405464.c2865151579@nixpkgs.nixlore.dev>
In-Reply-To: <405464@nixpkgs.nixlore.dev>
References: <405464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405464#issuecomment-2865151579
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405464`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14921525938

---
### `x86_64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- SDL_stretch
- barrage
- blender
- freedroid
- guile-sdl
- hheretic
- hhexen
- hivelytracker
- onscripter-en
- powermanga
- pterm
- sfxr
- tecnoballz
- tinyemu

  :x: 44 packages failed to build:

- SDL_mixer
- SDL_mixer.dev
- btanks
- dosbox
- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress, dwarf-fortress-packages.dwarf-fortress_0_47_05)
- dwarf-fortress-packages.dwarf-fortress-original
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- egoboo
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- grafx2
- grafx2.man
- hyperrogue
- jimtcl
- keen4
- mp3blaster
- np2kai
- odamex
- open-watcom-v2
- open-watcom-v2-unwrapped
- openocd
- openocd-rp2040
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perl540Packages.SDL
- perl540Packages.SDL.devdoc
- rott
- rott-shareware
- smpeg
- smpeg.dev
- tinygo
- trunk-recorder
- unscii
- unscii.extra

  :white_check_mark: 40 packages built:

- SDL (SDL_compat)
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_net
- SDL_sound
- SDL_ttf
- asap
- asap.dev
- ballerburg
- cgterm
- cheesecutter
- chickenPackages_5.chickenEggs.sdl-base
- curseofwar-sdl
- dgen-sdl
- goattracker
- goattracker-stereo
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- katawa-shoujo
- mjpegtoolsFull
- mjpegtoolsFull.lib
- perl538Packages.AlienSDL
- perl538Packages.AlienSDL.devdoc
- perl540Packages.AlienSDL
- perl540Packages.AlienSDL.devdoc
- qodem

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- SDL_stretch
- barrage
- blender
- freedroid
- guile-sdl
- hheretic
- hhexen
- hivelytracker
- onscripter-en
- powermanga
- pterm
- sfxr
- tecnoballz
- tinyemu

  :x: 29 packages failed to build:

- btanks
- dosbox
- egoboo
- frozen-bubble
- frozen-bubble.devdoc
- gmu
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- grafx2
- grafx2.man
- jimtcl
- keen4
- mp3blaster
- open-watcom-v2
- open-watcom-v2-unwrapped
- openocd
- openocd-rp2040
- perl538Packages.SDL
- perl538Packages.SDL.devdoc
- perl540Packages.SDL
- perl540Packages.SDL.devdoc
- tinygo
- trunk-recorder

  :white_check_mark: 48 packages built:

- SDL (SDL_compat)
- SDL_Pango
- SDL_gfx
- SDL_image
- SDL_image.dev
- SDL_mixer
- SDL_mixer.dev
- SDL_net
- SDL_sound
- SDL_ttf
- asap
- asap.dev
- ballerburg
- cgterm
- chickenPackages_5.chickenEggs.sdl-base
- curseofwar-sdl
- dgen-sdl
- goattracker
- goattracker-stereo
- haskellPackages.SDL
- haskellPackages.SDL-gfx
- haskellPackages.SDL-gfx.data
- haskellPackages.SDL-gfx.doc
- haskellPackages.SDL-image
- haskellPackages.SDL-image.data
- haskellPackages.SDL-image.doc
- haskellPackages.SDL-ttf
- haskellPackages.SDL-ttf.data
- haskellPackages.SDL-ttf.doc
- haskellPackages.SDL.data
- haskellPackages.SDL.doc
- haskellPackages.elerea-sdl
- haskellPackages.elerea-sdl.doc
- hyperrogue
- mjpegtoolsFull
- mjpegtoolsFull.lib
- odamex
- perl538Packages.AlienSDL
- perl538Packages.AlienSDL.devdoc
- perl540Packages.AlienSDL
- perl540Packages.AlienSDL.devdoc
- qodem
- rott
- rott-shareware
- smpeg
- smpeg.dev
- unscii
- unscii.extra
