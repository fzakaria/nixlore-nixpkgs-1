From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages_12.cutensor_1_4: not marked broken
Date: Mon, 22 Jan 2024 22:44:11 +0000
Message-ID: <283020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283020
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With https://github.com/NixOS/nixpkgs/pull/282185 merged, `cudaPackages` should mostly expose a static set of attributes on all platforms and for all releases. Naturally, not all combinations are actually supported due to version constraints or nvidia just not distributing stuff for some platforms. These should be marked either as `unsupported` or `broken` depending on the detail.

Here's one example where we apparently do not flag a broken package: https://gist.github.com/SomeoneSerge/967092ecce825268e0c4abf86aab1a7b#file-cudapackages-cutensor_1_4-log


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283020
