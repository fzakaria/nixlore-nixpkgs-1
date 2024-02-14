From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Wed, 14 Feb 2024 13:57:41 +0000
Message-ID: <288790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/tests/k3s: add etcd backend
nixos/tests/etcd: add k3s

I thought of this test as desirable to be executed on updates/changes to etcd and k3s.
Because it can validate each other. I tried to keep the test very minimalist. But let me know what you guys think.

> nix build .#k3s.passthru.tests.etcd
> nix build .#etcd.passthru.tests.k3s

CC maintainers: @bryanasdev000
* etcd: @offline @endocrimes
* k3s: @euank @mic92 @yajo 

Thanks in advance for your wiser insights.

## This PR is ready to be merged

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288790
base-commit: c5e62ec76a0198822c1cf017f83c1d4c9d1ceb60
