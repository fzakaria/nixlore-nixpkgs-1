From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psalm: 5.15.0 -> 5.16.0
Date: Sun, 03 Dec 2023 19:51:52 +0000
Message-ID: <271920.patch.0ba65ae2c70b@nixpkgs.nixlore.dev>
In-Reply-To: <271920@nixpkgs.nixlore.dev>
References: <271920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271920/commits/0ba65ae2c70bd8d69820b4b9026650f03a75a617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psalm/composer.lock           | 4640 +++++++++++++++++
 pkgs/by-name/ps/psalm/package.nix             |   27 +
 .../php-packages/psalm/composer.lock          | 4636 ----------------
 .../php-packages/psalm/default.nix            |   25 -
 pkgs/top-level/php-packages.nix               |    2 -
 5 files changed, 4667 insertions(+), 4663 deletions(-)
 create mode 100644 pkgs/by-name/ps/psalm/composer.lock
 create mode 100644 pkgs/by-name/ps/psalm/package.nix
 delete mode 100644 pkgs/development/php-packages/psalm/composer.lock
 delete mode 100644 pkgs/development/php-packages/psalm/default.nix

[nixlore: this patch is 349701 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ps/psalm/composer.lock b/pkgs/by-name/ps/psalm/composer.lock
diff --git a/pkgs/by-name/ps/psalm/package.nix b/pkgs/by-name/ps/psalm/package.nix
diff --git a/pkgs/development/php-packages/psalm/composer.lock b/pkgs/development/php-packages/psalm/composer.lock
diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0ba65ae2c70bd8d69820b4b9026650f03a75a617.patch
