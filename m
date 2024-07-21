From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arrow-glib: fix build
Date: Sun, 21 Jul 2024 19:19:28 +0000
Message-ID: <328966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328966
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arrow-glib: fix build

- migrate to by-name
- remove nested with
- order by alphabetical order items
- nixfmt

Failing build logs:
- x86_64-linux: https://hydra.nixos.org/build/267078977 | [logs](https://hydra.nixos.org/build/267078977/nixlog/1)
- aarch64-darwin: https://hydra.nixos.org/build/267078091

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328966
base-commit: 4d977903759aea84d9de3d8923f56d1946400e74
