From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pygame{,-ce}: migrate to sdl2-compat
Date: Sat, 17 May 2025 12:12:46 +0000
Message-ID: <407732.c2888346292@nixpkgs.nixlore.dev>
In-Reply-To: <407732@nixpkgs.nixlore.dev>
References: <407732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407732#issuecomment-2888346292
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pygame-ce` for darwin is also broken on `master`: https://hydra.nixos.org/build/297415331

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

---
### `x86_64-linux`

  :white_check_mark: 74 packages built:

- _20kly
- brutalmaze
- brutalmaze.dist
- drum-machine
- easyabc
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
- python312Packages.torchrl
- python312Packages.torchrl.dist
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
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- python312Packages.brax
- python312Packages.brax.dist

  :x: 8 packages failed to build:

- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist

  :white_check_mark: 47 packages built:

- _20kly
- endgame-singularity
- endgame-singularity.dist
- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- pysolfc
- pysolfc.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pygame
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
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.minari
- python313Packages.minari.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pygame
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
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist

  :x: 12 packages failed to build:

- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.skrl
- python313Packages.skrl.dist

  :white_check_mark: 37 packages built:

- _20kly
- endgame-singularity
- endgame-singularity.dist
- pysolfc
- pysolfc.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pygame
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pygame
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
