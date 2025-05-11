From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/application/graphics: use callPackage
Date: Sun, 11 May 2025 04:44:10 +0000
Message-ID: <406042.c2869415438@nixpkgs.nixlore.dev>
In-Reply-To: <406042@nixpkgs.nixlore.dev>
References: <406042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406042#issuecomment-2869415438
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406042`

Logs: https://github.com/awwpotato/nixpkgs-review-gha/actions/runs/14951946254

---
### `x86_64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- luminanceHDR
- meshlab-unstable
- qtikz
- yacreader

  :white_check_mark: 15 packages built:

- glabels-qt
- hdrmerge
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- mandelbulber
- meshlab
- openboard
- openscad
- photoflare
- rapid-photo-downloader
- rapid-photo-downloader.dist
- scantailor-advanced
- snis-unwrapped

---
### `aarch64-linux` (sandbox = true)

  :x: 4 packages failed to build:

- luminanceHDR
- meshlab-unstable
- qtikz
- yacreader

  :white_check_mark: 15 packages built:

- glabels-qt
- hdrmerge
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- mandelbulber
- meshlab
- openboard
- openscad
- photoflare
- rapid-photo-downloader
- rapid-photo-downloader.dist
- scantailor-advanced
- snis-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist

  :x: 2 packages failed to build:

- openscad
- yacreader

  :white_check_mark: 1 package built:

- scantailor-advanced

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist

  :x: 1 package failed to build:

- yacreader

  :white_check_mark: 2 packages built:

- openscad
- scantailor-advanced
