From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] viddy: 1.1.5 -> 1.2.0
Date: Thu, 31 Oct 2024 03:17:00 +0000
Message-ID: <352525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352525
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `gh pr create --fill` so lost the template.

But it built on
- [x] x86_64-linux
  - /nix/store/pm592n682d0gmagm9vb3xsfi4csn3dx9-viddy-1.2.0
- [x] aarch64-linux (cross compiled and binfmt ran)
  - /nix/store/g97zs1ximpifbpvq4xjys4kd3kmb9xmr-viddy-aarch64-unknown-linux-gnu-1.2.0

nixpkgs-review
```console
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
....
1 package updated:
viddy (1.1.5 → 1.2.0)
```

Also fixes update script. It was default.nix before moving it to `pkgs/by-name/package.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352525
base-commit: 4221944fb98f65cea18add1b6b0c90a8d3ce4748
