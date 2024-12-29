From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patool: 2.4.0 -> 3.1.0
Date: Sun, 29 Dec 2024 11:25:12 +0000
Message-ID: <368882.c2564693026@nixpkgs.nixlore.dev>
In-Reply-To: <368882@nixpkgs.nixlore.dev>
References: <368882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368882#issuecomment-2564693026
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368882`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- portmod
- portmod.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist

  :white_check_mark: 14 packages built:

- bottles
- bottles-unwrapped
- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- patool (python312Packages.patool)
- patool.dist (python312Packages.patool.dist)
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.patool
- python313Packages.patool.dist

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist

  :white_check_mark: 12 packages built:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- patool (python312Packages.patool)
- patool.dist (python312Packages.patool.dist)
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.patool
- python313Packages.patool.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist

  :white_check_mark: 12 packages built:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- patool (python312Packages.patool)
- patool.dist (python312Packages.patool.dist)
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.patool
- python313Packages.patool.dist

Edit: portmod failures are unrelated. See https://github.com/NixOS/nixpkgs/pull/353324
