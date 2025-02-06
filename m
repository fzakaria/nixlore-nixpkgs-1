From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Thu, 06 Feb 2025 08:48:58 +0000
Message-ID: <379406.r2598021319@nixpkgs.nixlore.dev>
In-Reply-To: <379406@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#pullrequestreview-2598021319
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review says PFLOTRAN is the only package broken by this update, which is an acceptable breakage for me. I haven't tested the python bindings, but the rest looks good to me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379406`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pflotran

  :white_check_mark: 9 packages built:

- getdp
- petsc
- precice
- python312Packages.petsc4py
- python312Packages.pyprecice
- python312Packages.pyprecice.dist
- python313Packages.petsc4py
- python313Packages.pyprecice
- python313Packages.pyprecice.dist

Reviewed-by: sheepforce <sheepforce@users.noreply.github.com>
