From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: use `useFetchCargoVendor`
Date: Mon, 18 Nov 2024 13:58:30 +0000
Message-ID: <356959.patch.559606f841c8@nixpkgs.nixlore.dev>
In-Reply-To: <356959@nixpkgs.nixlore.dev>
References: <356959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356959/commits/559606f841c883bcc205fe6c41a0a6a8b94f2cf5
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/polkadot/Cargo.lock           | 24352 ----------------
 .../blockchains/polkadot/default.nix          |     8 +-
 2 files changed, 2 insertions(+), 24358 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/polkadot/Cargo.lock

[nixlore: this patch is 540854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/polkadot/Cargo.lock b/pkgs/applications/blockchains/polkadot/Cargo.lock
diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/559606f841c883bcc205fe6c41a0a6a8b94f2cf5.patch
