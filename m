From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [wip] k3s: update versions 1.29, 1.28, 1.27
Date: Fri, 03 May 2024 14:30:38 +0000
Message-ID: <308818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308818
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* k3s_1_29: 1.29.3+k3s1 -> 1.29.4+k3s1
* k3s_1_28: 1.28.8+k3s1 -> 1.28.9+k3s1
* k3s_1_27: 1.27.12+k3s1 -> 1.27.13+k3s1

Pending: As predicted by Euank, the patch that reverts go version pinning has conflicted. It needs adaptation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308818
base-commit: ff4efc65ca536bf67f8ae18dad90aa50d69bf578
