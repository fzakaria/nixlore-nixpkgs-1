From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polkadot: use new cargo fetcher
Date: Sun, 29 Dec 2024 16:41:11 +0000
Message-ID: <369180.patch.dbbaa9e1c48e@nixpkgs.nixlore.dev>
In-Reply-To: <369180@nixpkgs.nixlore.dev>
References: <369180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369180/commits/dbbaa9e1c48e0ef2b6bc72797aae64168ae36580
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/polkadot/Cargo.lock           | 27634 ----------------
 .../blockchains/polkadot/default.nix          |    15 +-
 2 files changed, 2 insertions(+), 27647 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/polkadot/Cargo.lock

[nixlore: this patch is 633237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/polkadot/Cargo.lock b/pkgs/applications/blockchains/polkadot/Cargo.lock
diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dbbaa9e1c48e0ef2b6bc72797aae64168ae36580.patch
