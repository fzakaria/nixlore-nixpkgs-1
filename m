From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modules in `by-name` package directories
Date: Thu, 13 Feb 2025 08:21:27 +0000
Message-ID: <381677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381677
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two packages in `by-name` containing a `module.nix` file, to my knowledge this was [only envisioned](https://github.com/NixOS/rfcs/blob/25c3f524631000b851375e7b96223a56e71cc0e2/rfcs/0140-simple-package-paths.md?plain=1#L252) in the RFC and never implemented.
- [pkgs/by-name/lo/local-ai/module.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/lo/local-ai/module.nix)
- [pkgs/by-name/sa/amsung-unified-linux-driver_1_00_36/module.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix)

They are not added to the all-modules list and indeed I cannot find the options they declare on NixOS search.
What is going on here?

Tagging `local-ai` maintainers: @onny @ck3d 

Moreover `local-ai` also has `lib.nix` and `tests.nix` in `pkgs/by-name/lo/local-ai`, is that test ever executed?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381677
