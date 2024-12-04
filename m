From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-scripts: add bash to inputs
Date: Wed, 04 Dec 2024 20:47:23 +0000
Message-ID: <361870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361870
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These scripts depend on bash via `/bin/sh` or `/usr/bin/env bash`.

I believe this change is only required because I enabled `strictDepsByDefault` in my checkout (#178468).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361870
base-commit: d7873e29680db77753a1293bc3ab960762896ad0
