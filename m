From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Removing 1Mb worth of Cargo lock
Date: Tue, 11 Mar 2025 19:57:31 +0000
Message-ID: <389062.patch.9bd3f17499cc@nixpkgs.nixlore.dev>
In-Reply-To: <389062@nixpkgs.nixlore.dev>
References: <389062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389062/commits/9bd3f17499ccd052457a249ba031754b83878792
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/lighthouse/Cargo.lock         |  9995 -----------
 .../blockchains/lighthouse/default.nix        |    14 +-
 pkgs/by-name/op/openvmm/Cargo.lock            |  8750 ---------
 pkgs/by-name/op/openvmm/package.nix           |    11 +-
 pkgs/by-name/so/solana-cli/Cargo.lock         |  9443 ----------
 pkgs/by-name/so/solana-cli/package.nix        |    12 +-
 pkgs/by-name/sq/sqld/Cargo.lock               |  7655 --------
 pkgs/by-name/sq/sqld/package.nix              |    11 +-
 pkgs/by-name/wi/windmill/Cargo.lock           | 14648 ----------------
 pkgs/by-name/wi/windmill/package.nix          |    11 +-
 10 files changed, 10 insertions(+), 50540 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/lighthouse/Cargo.lock
 delete mode 100644 pkgs/by-name/op/openvmm/Cargo.lock
 delete mode 100644 pkgs/by-name/so/solana-cli/Cargo.lock
 delete mode 100644 pkgs/by-name/sq/sqld/Cargo.lock
 delete mode 100644 pkgs/by-name/wi/windmill/Cargo.lock

[nixlore: this patch is 1176972 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/lighthouse/Cargo.lock b/pkgs/applications/blockchains/lighthouse/Cargo.lock
diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
diff --git a/pkgs/by-name/op/openvmm/Cargo.lock b/pkgs/by-name/op/openvmm/Cargo.lock
diff --git a/pkgs/by-name/op/openvmm/package.nix b/pkgs/by-name/op/openvmm/package.nix
diff --git a/pkgs/by-name/so/solana-cli/Cargo.lock b/pkgs/by-name/so/solana-cli/Cargo.lock
diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
diff --git a/pkgs/by-name/sq/sqld/Cargo.lock b/pkgs/by-name/sq/sqld/Cargo.lock
diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
diff --git a/pkgs/by-name/wi/windmill/Cargo.lock b/pkgs/by-name/wi/windmill/Cargo.lock
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9bd3f17499ccd052457a249ba031754b83878792.patch
