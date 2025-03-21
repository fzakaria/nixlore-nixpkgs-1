From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pygame-sdl2: 8.3.5.25022704 -> 8.3.7.25031702; renpy: 8.3.6.25022803 -> 8.3.7.25031702
Date: Fri, 21 Mar 2025 08:06:52 +0000
Message-ID: <391742.c2742626258@nixpkgs.nixlore.dev>
In-Reply-To: <391742@nixpkgs.nixlore.dev>
References: <391742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391742#issuecomment-2742626258
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing to python3 simple did the trick.
[This](https://github.com/NixOS/nixpkgs/pull/388123) should probably be closed as well, but it got updated to a newer version since the last PR got opened and until it got merged (8.3.7.25031702).
Should probably update this PR to the lastest version as well before merging.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 391742`

Logs: https://github.com/KSJ2000/nixpkgs-review-gha/actions/runs/13986534843

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- katawa-shoujo-re-engineered
- python312Packages.pygame-sdl2
- python312Packages.pygame-sdl2.dist
- python313Packages.pygame-sdl2
- python313Packages.pygame-sdl2.dist
- renpy

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- katawa-shoujo-re-engineered
- python312Packages.pygame-sdl2
- python312Packages.pygame-sdl2.dist
- python313Packages.pygame-sdl2
- python313Packages.pygame-sdl2.dist
- renpy

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- katawa-shoujo-re-engineered
- python312Packages.pygame-sdl2
- python312Packages.pygame-sdl2.dist
- python313Packages.pygame-sdl2
- python313Packages.pygame-sdl2.dist
- renpy

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- katawa-shoujo-re-engineered
- python312Packages.pygame-sdl2
- python312Packages.pygame-sdl2.dist
- python313Packages.pygame-sdl2
- python313Packages.pygame-sdl2.dist
- renpy

![image](https://github.com/user-attachments/assets/136a7d64-edec-43bf-805c-db7220fc4aca)
