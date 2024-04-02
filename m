From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_27: 1.27.11+k3s1 -> 1.27.12+k3s1
Date: Tue, 02 Apr 2024 11:52:44 +0000
Message-ID: <300931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300931
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s_1_27: 1.27.11+k3s1 -> 1.27.12+k3s1

Release: https://github.com/k3s-io/k3s/releases/tag/v1.27.12%2Bk3s1

Testing done:
> nix build .#k3s_1_27
> nix build .#k3s_1_27.passthru.tests.{single-node,multi-node,etcd}

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300931
base-commit: 698c0f92b6c35ae8672a45fdbbe3228a09d06d15
