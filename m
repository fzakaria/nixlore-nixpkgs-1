From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.3.1 -> 3.3.2
Date: Tue, 29 Apr 2025 06:58:24 +0000
Message-ID: <402670.c2837693731@nixpkgs.nixlore.dev>
In-Reply-To: <402670@nixpkgs.nixlore.dev>
References: <402670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402670#issuecomment-2837693731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402670`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 31 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- mujoco
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.mujoco
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.mujoco.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :x: 18 packages failed to build:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist

  :white_check_mark: 13 packages built:

- mujoco
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.mujoco
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.mujoco.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist

---
### `x86_64-darwin`

  :fast_forward: 9 packages marked as broken and skipped:

- mujoco
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco.dist

---
### `aarch64-darwin`

  :fast_forward: 15 packages marked as broken and skipped:

- mujoco
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.mujoco
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.mujoco.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist
