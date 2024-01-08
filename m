From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda-samples: move out of pkgs/test
Date: Mon, 08 Jan 2024 22:32:23 +0000
Message-ID: <279703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279703
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

> ...`pkgs/test/cuda/*/extension.nix` are being used to extend the cudaPackages set.
> This is not great, it violates implicit Nixpkgs boundary: pkgs/test should only contain files to test the entire package set, the package set should not depend on this.
> https://github.com/NixOS/nixpkgs/pull/279684#issuecomment-1881875723


@NixOS/cuda-maintainers 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279703
