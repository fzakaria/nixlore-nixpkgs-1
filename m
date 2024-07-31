From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongosh: move to by-name
Date: Wed, 31 Jul 2024 01:47:46 +0000
Message-ID: <331185.patch.f6ae7ada4955@nixpkgs.nixlore.dev>
In-Reply-To: <331185@nixpkgs.nixlore.dev>
References: <331185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331185/commits/f6ae7ada49554f4c39a99e6e001a6d4baccdf536
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package-lock.json     | 5779 +++++++++++++++++
 pkgs/by-name/mo/mongosh/package.nix           |   44 +
 pkgs/by-name/mo/mongosh/source.json           |    6 +
 pkgs/by-name/mo/mongosh/update.sh             |   25 +
 pkgs/development/tools/mongosh/default.nix    |   44 -
 .../tools/mongosh/package-lock.json           | 5779 -----------------
 pkgs/development/tools/mongosh/source.json    |    6 -
 pkgs/development/tools/mongosh/update.sh      |   25 -
 pkgs/top-level/all-packages.nix               |    2 -
 9 files changed, 5854 insertions(+), 5856 deletions(-)
 create mode 100644 pkgs/by-name/mo/mongosh/package-lock.json
 create mode 100644 pkgs/by-name/mo/mongosh/package.nix
 create mode 100644 pkgs/by-name/mo/mongosh/source.json
 create mode 100755 pkgs/by-name/mo/mongosh/update.sh
 delete mode 100644 pkgs/development/tools/mongosh/default.nix
 delete mode 100644 pkgs/development/tools/mongosh/package-lock.json
 delete mode 100644 pkgs/development/tools/mongosh/source.json
 delete mode 100755 pkgs/development/tools/mongosh/update.sh

[nixlore: this patch is 467796 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/mo/mongosh/package-lock.json b/pkgs/by-name/mo/mongosh/package-lock.json
diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
diff --git a/pkgs/by-name/mo/mongosh/source.json b/pkgs/by-name/mo/mongosh/source.json
diff --git a/pkgs/by-name/mo/mongosh/update.sh b/pkgs/by-name/mo/mongosh/update.sh
diff --git a/pkgs/development/tools/mongosh/default.nix b/pkgs/development/tools/mongosh/default.nix
diff --git a/pkgs/development/tools/mongosh/package-lock.json b/pkgs/development/tools/mongosh/package-lock.json
diff --git a/pkgs/development/tools/mongosh/source.json b/pkgs/development/tools/mongosh/source.json
diff --git a/pkgs/development/tools/mongosh/update.sh b/pkgs/development/tools/mongosh/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f6ae7ada49554f4c39a99e6e001a6d4baccdf536.patch
