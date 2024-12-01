From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytensor: disable failing tests on darwin
Date: Sun, 01 Dec 2024 12:01:07 +0000
Message-ID: <360745.c2509734501@nixpkgs.nixlore.dev>
In-Reply-To: <360745@nixpkgs.nixlore.dev>
References: <360745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360745#issuecomment-2509734501
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360745`

---
### `x86_64-linux`

---
### `aarch64-linux`

---
### `x86_64-darwin`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python311Packages.bambi
- python311Packages.bambi.dist
- python312Packages.bambi
- python312Packages.bambi.dist

  :white_check_mark: 8 packages built:

- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
