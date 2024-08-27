From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra timeouts on Darwin (`sdl-config`)
Date: Tue, 27 Aug 2024 21:31:00 +0000
Message-ID: <337805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337805
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed quite a few packages that timed out on Hydra when invoking `sdl-config` during the build process. 

https://hydra.nixos.org/eval/1808505

Here's a few of those:

- `dosbox` ->  https://hydra.nixos.org/build/269268870/nixlog/1 (builds fine on local machine,  `aarch64-darwin`)
- `frozen-bubble` -> https://hydra.nixos.org/build/270631731/nixlog/2 (builds fine on local machine,  `aarch64-darwin`)
- `open-watcom-v2` -> https://hydra.nixos.org/build/269278984/nixlog/1 (builds fine on local machine,  `aarch64-darwin`)
- `SDL_sound` -> https://hydra.nixos.org/build/269442727/nixlog/1 (builds fine on local machine,  `aarch64-darwin`)

They all seem to have the same behaviour - worked until 2024-05-21, then stopped working around 2024-06-06

![image](https://github.com/user-attachments/assets/19b4b587-cf4e-46b6-997b-16f5b5c69d5e)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337805
