From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cudatoolkit: rename, replace with a symlinkJoin
Date: Wed, 13 Mar 2024 17:35:56 +0000
Message-ID: <295655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295655
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

- Rename `cudatoolkit -> cudatoolkit-legacy-runfile`
- Re-expose `cudatoolkit = symlinkJoin { paths = [ cuda_nvcc cuda_cudart ... ]; ...; }`
  - ~~Bonus points: one could introduce a `withPackages` to define the `symlinkJoin`, and then export that as `cudatoolkit.withPackages`~~
- Update the release notes

@NixOS/cuda-maintainers @hacker1024 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295655
