From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ioquake3: enable build on darwin and add high-res mods
Date: Sat, 07 Jun 2025 11:28:33 +0000
Message-ID: <388021.c2952375611@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021#issuecomment-2952375611
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388021`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- ioq3-scion
- ioquake3
- quake3arena
- quake3arena-hires
- quake3arenadata
- quake3demo
- quake3demo-hires
- quake3hires

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- ioq3-scion
- ioquake3
- quake3arena
- quake3arena-hires
- quake3arenadata
- quake3demo
- quake3demo-hires
- quake3hires

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 7 packages built:

- ioquake3
- quake3arena
- quake3arena-hires
- quake3arenadata
- quake3demo
- quake3demo-hires
- quake3hires

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ioq3-scion

  :white_check_mark: 7 packages built:

- ioquake3
- quake3arena
- quake3arena-hires
- quake3arenadata
- quake3demo
- quake3demo-hires
- quake3hires

[ioq3-scion is broken because of compilation failure, possibly something upstream needs to fix](https://github.com/lschulz/pan-bindings/issues/3)
