From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solana-validator: migrate to by-name
Date: Sun, 14 Apr 2024 11:53:04 +0000
Message-ID: <304009.patch.41b9b176ca1c@nixpkgs.nixlore.dev>
In-Reply-To: <304009@nixpkgs.nixlore.dev>
References: <304009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304009/commits/41b9b176ca1ced41dc679bc4063ba5a434f151f4
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/solana-validator/Cargo.lock   | 9147 -----------------
 .../blockchains/solana-validator/default.nix  |  106 -
 .../blockchains/solana-validator/pin.json     |    4 -
 .../blockchains/solana-validator/update.sh    |   33 -
 pkgs/by-name/so/solana-validator/Cargo.lock   | 9147 +++++++++++++++++
 pkgs/by-name/so/solana-validator/package.nix  |  106 +
 pkgs/by-name/so/solana-validator/pin.json     |    4 +
 pkgs/by-name/so/solana-validator/update.sh    |   33 +
 pkgs/top-level/all-packages.nix               |    2 -
 9 files changed, 9290 insertions(+), 9292 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/solana-validator/Cargo.lock
 delete mode 100644 pkgs/applications/blockchains/solana-validator/default.nix
 delete mode 100644 pkgs/applications/blockchains/solana-validator/pin.json
 delete mode 100755 pkgs/applications/blockchains/solana-validator/update.sh
 create mode 100644 pkgs/by-name/so/solana-validator/Cargo.lock
 create mode 100644 pkgs/by-name/so/solana-validator/package.nix
 create mode 100644 pkgs/by-name/so/solana-validator/pin.json
 create mode 100755 pkgs/by-name/so/solana-validator/update.sh

[nixlore: this patch is 442317 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/solana-validator/Cargo.lock b/pkgs/applications/blockchains/solana-validator/Cargo.lock
diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
diff --git a/pkgs/applications/blockchains/solana-validator/pin.json b/pkgs/applications/blockchains/solana-validator/pin.json
diff --git a/pkgs/applications/blockchains/solana-validator/update.sh b/pkgs/applications/blockchains/solana-validator/update.sh
diff --git a/pkgs/by-name/so/solana-validator/Cargo.lock b/pkgs/by-name/so/solana-validator/Cargo.lock
diff --git a/pkgs/by-name/so/solana-validator/package.nix b/pkgs/by-name/so/solana-validator/package.nix
diff --git a/pkgs/by-name/so/solana-validator/pin.json b/pkgs/by-name/so/solana-validator/pin.json
diff --git a/pkgs/by-name/so/solana-validator/update.sh b/pkgs/by-name/so/solana-validator/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/41b9b176ca1ced41dc679bc4063ba5a434f151f4.patch
