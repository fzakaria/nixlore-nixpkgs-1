From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.buildPythonApplication` doesn't pick up `nativeInstallCheckInputs`
Date: Fri, 27 Jun 2025 13:31:15 +0000
Message-ID: <420531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420531
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, nvitop:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/nv/nvitop/package.nix#L33 https://hydra.nixos.org/build/299781267/nixlog/1

`versionCheckHook` is added, but not run. I probably remember that for python, `installCheckPhase` and `checkPhase` were merged to some extent, but I'm afraid we still want to make both work, or throw a warning here.

-----

@natsukium @fabaff @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420531
