From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 12:03:22 +0000
Message-ID: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_5: fix update script

Test routine, either:
> nix-shell ./maintainers/scripts/update.nix --argstr package etcd_3_5

Or:
> ./pkgs/servers/etcd/3.5/update.sh

CC @dtomvan @offline @cafkafk @illustris

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403032
base-commit: c131f21806d773c2ecb50ce094de7cf1dbca5206
