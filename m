From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] k3s: enforce rfc 0166 format
Date: Tue, 07 May 2024 18:03:01 +0000
Message-ID: <309904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309904
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: enforce RFC 0166 format

* k3s: format with nixfmt-rfc-style
* k3s: update update-script for nixfmt-rfc-style
* github/workflows: add k3s to check-nix-format
* git-blame-ignore-revs: format k3s with nixfmt-rfc-style

---
GitHub: https://github.com/NixOS/nixpkgs/pull/309904
base-commit: 9defb411b4a6639ecff3f2f4757f88514289b6c2
