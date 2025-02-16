From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] matrix-appservice-slack: move matrix-sdk-crypto-nodejs@0.1.0-beta3 into subfolder
Date: Sun, 16 Feb 2025 20:53:32 +0000
Message-ID: <382659.patch.900ec4b03e52@nixpkgs.nixlore.dev>
In-Reply-To: <382659@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659/commits/900ec4b03e527c9a204eff19ec4ff260c44774cb
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Cargo-beta.3.lock                         | 5564 +++++++++++++++++
 .../package.nix                               |   76 +
 .../remove-duplicate-dependency.patch         |   55 +
 .../ma/matrix-appservice-slack/package.nix    |    4 +-
 .../Cargo-beta.3.lock                         | 5564 -----------------
 .../matrix-sdk-crypto-nodejs/beta3.nix        |   76 -
 .../remove-duplicate-dependency.patch         |   55 -
 pkgs/top-level/all-packages.nix               |    1 -
 8 files changed, 5697 insertions(+), 5698 deletions(-)
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/Cargo-beta.3.lock
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/package.nix
 create mode 100644 pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/remove-duplicate-dependency.patch
 delete mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock
 delete mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix
 delete mode 100644 pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch

[nixlore: this patch is 283548 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/Cargo-beta.3.lock b/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/Cargo-beta.3.lock
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/package.nix b/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/package.nix
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/remove-duplicate-dependency.patch b/pkgs/by-name/ma/matrix-appservice-slack/matrix-sdk-crypto-nodejs-0_1_0-beta_3/remove-duplicate-dependency.patch
diff --git a/pkgs/by-name/ma/matrix-appservice-slack/package.nix b/pkgs/by-name/ma/matrix-appservice-slack/package.nix
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/Cargo-beta.3.lock
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/beta3.nix
diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/remove-duplicate-dependency.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/900ec4b03e527c9a204eff19ec4ff260c44774cb.patch
