From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solana-cli: migrate to by-name
Date: Thu, 11 Apr 2024 08:24:53 +0000
Message-ID: <303306.patch.5150491fd431@nixpkgs.nixlore.dev>
In-Reply-To: <303306@nixpkgs.nixlore.dev>
References: <303306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303306/commits/5150491fd4318c9c2b79c25cd7b92bc2baaec793
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/solana/Cargo.lock             | 9147 -----------------
 .../blockchains/solana/default.nix            |  106 -
 pkgs/by-name/so/solana-cli/Cargo.lock         | 9147 +++++++++++++++++
 pkgs/by-name/so/solana-cli/package.nix        |  106 +
 pkgs/top-level/all-packages.nix               |    2 -
 5 files changed, 9253 insertions(+), 9255 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/solana/Cargo.lock
 delete mode 100644 pkgs/applications/blockchains/solana/default.nix
 create mode 100644 pkgs/by-name/so/solana-cli/Cargo.lock
 create mode 100644 pkgs/by-name/so/solana-cli/package.nix

[nixlore: this patch is 438290 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/solana/Cargo.lock b/pkgs/applications/blockchains/solana/Cargo.lock
diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
diff --git a/pkgs/by-name/so/solana-cli/Cargo.lock b/pkgs/by-name/so/solana-cli/Cargo.lock
diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5150491fd4318c9c2b79c25cd7b92bc2baaec793.patch
