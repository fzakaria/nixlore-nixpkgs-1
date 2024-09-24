From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.arviz: disable tests on darwin (segfault)
Date: Tue, 24 Sep 2024 15:16:56 +0000
Message-ID: <344228.c2371606720@nixpkgs.nixlore.dev>
In-Reply-To: <344228@nixpkgs.nixlore.dev>
References: <344228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344228#issuecomment-2371606720
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

- Command: `nixpkgs-review pr 344228`
- Systems: `x86_64-linux`,`aarch64-linux`,`x86_64-darwin`,`aarch64-darwin`

---
### `x86_64-linux`

---
### `aarch64-linux`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.pymc
- python311Packages.pymc.dist

  :white_check_mark: 8 packages built:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.corner
- python311Packages.corner.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.corner
- python312Packages.corner.dist

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.pymc
- python311Packages.pymc.dist

  :x: 4 packages failed to build:

- python311Packages.corner
- python311Packages.corner.dist
- python312Packages.corner
- python312Packages.corner.dist

  :white_check_mark: 4 packages built:

- python311Packages.arviz
- python311Packages.arviz.dist
- python312Packages.arviz
- python312Packages.arviz.dist
