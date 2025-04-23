From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pygame{,-ce}: unbreak on darwin
Date: Wed, 23 Apr 2025 23:15:40 +0000
Message-ID: <401206.c2825735504@nixpkgs.nixlore.dev>
In-Reply-To: <401206@nixpkgs.nixlore.dev>
References: <401206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401206#issuecomment-2825735504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401206`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :x: 1 package failed to build:

- easyabc

  :white_check_mark: 77 packages built:

- SDL2_classic_image
- SDL2_classic_mixer
- SDL2_classic_mixer.dev
- SDL2_classic_mixer_2_0
- SDL2_classic_mixer_2_0.dev
- SDL2_classic_ttf
- _20kly
- brutalmaze
- brutalmaze.dist
- drum-machine
- endgame-singularity
- endgame-singularity.dist
- frescobaldi
- frescobaldi.dist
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
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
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
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- video2midi

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :x: 1 package failed to build:

- easyabc

  :white_check_mark: 77 packages built:

- SDL2_classic_image
- SDL2_classic_mixer
- SDL2_classic_mixer.dev
- SDL2_classic_mixer_2_0
- SDL2_classic_mixer_2_0.dev
- SDL2_classic_ttf
- _20kly
- brutalmaze
- brutalmaze.dist
- drum-machine
- endgame-singularity
- endgame-singularity.dist
- frescobaldi
- frescobaldi.dist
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
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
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
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.open-interpreter
- python313Packages.open-interpreter.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- video2midi

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist

  :white_check_mark: 51 packages built:

- SDL2_classic_image
- SDL2_classic_mixer
- SDL2_classic_mixer.dev
- SDL2_classic_mixer_2_0
- SDL2_classic_mixer_2_0.dev
- SDL2_classic_ttf
- _20kly
- endgame-singularity
- endgame-singularity.dist
- pysolfc
- pysolfc.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pygame
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- python312Packages.brax
- python312Packages.brax.dist

  :x: 2 packages failed to build:

- python313Packages.skrl
- python313Packages.skrl.dist

  :white_check_mark: 51 packages built:

- SDL2_classic_image
- SDL2_classic_mixer
- SDL2_classic_mixer.dev
- SDL2_classic_mixer_2_0
- SDL2_classic_mixer_2_0.dev
- SDL2_classic_ttf
- _20kly
- endgame-singularity
- endgame-singularity.dist
- pysolfc
- pysolfc.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pygame
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
