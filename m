From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_mixer: fix configure warnings
Date: Sat, 26 Apr 2025 17:10:15 +0000
Message-ID: <402066.c2832444857@nixpkgs.nixlore.dev>
In-Reply-To: <402066@nixpkgs.nixlore.dev>
References: <402066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402066#issuecomment-2832444857
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402066`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- cables
- fspy
- python312Packages.torchrl
- python312Packages.torchrl.dist

  :x: 58 packages failed to build:

- _20kly
- brutalmaze
- brutalmaze.dist
- cdogs-sdl
- commandergenius
- craftos-pc
- drum-machine
- dsda-doom
- easyabc
- endgame-singularity
- endgame-singularity.dist
- freeciv_sdl2
- frescobaldi
- frescobaldi.dist
- frogatto
- lincity_ng
- mar1d
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- open-interpreter (python312Packages.open-interpreter)
- open-interpreter.dist (python312Packages.open-interpreter.dist)
- pysolfc
- pysolfc.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pyautogui
- python312Packages.pyautogui.dist
- python312Packages.pygame
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- rocksndiamonds
- video2midi
- vscode-extensions.jackmacwindows.craftos-pc

  :white_check_mark: 162 packages built:

- SDL2_classic_mixer
- SDL2_classic_mixer.dev
- SDL2_classic_mixer_2_0
- SDL2_classic_mixer_2_0.dev
- SDL2_mixer
- SDL2_mixer.dev
- SDL2_mixer_2_0
- SDL2_mixer_2_0.dev
- _1oom
- _1oom.doc
- abbaye-des-morts
- abuse
- appimage-run
- archipelago
- archipelago-minecraft
- augustus
- blobwars
- blockattack
- blockattack.man
- buckets
- cataclysm-dda
- cataclysm-dda-git
- chocolate-doom
- chocolate-doom.man
- chromium-bsu
- code-cursor
- corsix-th
- crawlTiles
- crispy-doom
- dbgate
- deskreen
- domino-chain
- doomretro
- dreamchess
- dxx-rebirth
- ecwolf
- eduke32
- enigma
- eternity
- fflogs
- fheroes2
- flare
- freeciv (freeciv_gtk)
- freeciv_qt
- fteqw
- gearlever
- gemrb
- guile-chickadee
- guile-sdl2
- hamrs
- hamrs-pro
- hedgewars
- httpie-desktop
- hydralauncher
- hypseus-singe
- immersed
- infra-arcana
- instead
- ivan
- jetbrains-toolbox
- julius
- jumpnbump
- katawa-shoujo-re-engineered
- lbreakouthd
- liberal-crime-squad
- lpairs2
- ltris
- manaplus
- mochi
- mqttx
- narsil
- navicat-premium
- nsz (python312Packages.nsz)
- nsz.dist (python312Packages.nsz.dist)
- nxengine-evo
- opendune
- opensupaplex
- p3x-onenote
- parsify
- pinball
- pingus
- prboom-plus
- principia
- python312Packages.kivy
- python312Packages.kivy-garden-modernmenu
- python312Packages.kivy-garden-modernmenu.dist
- python312Packages.kivy.dist
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.pygame-sdl2
- python312Packages.pygame-sdl2.dist
- python312Packages.pysdl2
- python312Packages.pysdl2.dist
- python312Packages.vulkan
- python312Packages.vulkan.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.kivy
- python313Packages.kivy-garden-modernmenu
- python313Packages.kivy-garden-modernmenu.dist
- python313Packages.kivy.dist
- python313Packages.nsz
- python313Packages.nsz.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame-sdl2
- python313Packages.pygame-sdl2.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.pysdl2
- python313Packages.pysdl2.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.vulkan
- python313Packages.vulkan.dist
- renpy
- requestly
- retrofe
- rigel-engine
- ringracers
- ryubing
- ryujinx
- sfrotz
- space-cadet-pinball
- srb2
- srb2kart
- status-im
- steamos-devkit
- steamos-devkit.dist
- supermariowar
- taisei
- tauon
- tauon.dist
- the-legend-of-edgar
- toppler
- trackballs
- trezor-suite
- tuxpaint
- ultrastardx
- upscaler
- vcmi
- vengi-tools
- vrcx
- wargus
- wesnoth (wesnoth-dev)
- wootility
- xlights
- xmoto
