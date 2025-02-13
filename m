From: "Thao Le-Phuong" <tlephuon@ciena.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lerna: init at 8.1.9
Date: Thu, 13 Feb 2025 01:07:58 +0000
Message-ID: <381617.patch.634383be8aa9@nixpkgs.nixlore.dev>
In-Reply-To: <381617@nixpkgs.nixlore.dev>
References: <381617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381617/commits/634383be8aa9180f49bef78c05508c85e3855855
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Include lerna_6 and lerna_8 variants
---
 pkgs/development/node-packages/aliases.nix    |    1 +
 .../node-packages/node-packages.json          |    1 -
 .../node-packages/node-packages.nix           | 1041 --
 pkgs/development/tools/lerna/default.nix      |   37 +
 pkgs/development/tools/lerna/generic.nix      |   34 +
 .../tools/lerna/package-lock.v6.json          | 8945 +++++++++++++++++
 .../tools/lerna/package-lock.v8.json          | 6766 +++++++++++++
 pkgs/top-level/all-packages.nix               |    4 +
 8 files changed, 15787 insertions(+), 1042 deletions(-)
 create mode 100644 pkgs/development/tools/lerna/default.nix
 create mode 100644 pkgs/development/tools/lerna/generic.nix
 create mode 100644 pkgs/development/tools/lerna/package-lock.v6.json
 create mode 100644 pkgs/development/tools/lerna/package-lock.v8.json

[nixlore: this patch is 631025 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/lerna/default.nix b/pkgs/development/tools/lerna/default.nix
diff --git a/pkgs/development/tools/lerna/generic.nix b/pkgs/development/tools/lerna/generic.nix
diff --git a/pkgs/development/tools/lerna/package-lock.v6.json b/pkgs/development/tools/lerna/package-lock.v6.json
diff --git a/pkgs/development/tools/lerna/package-lock.v8.json b/pkgs/development/tools/lerna/package-lock.v8.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/634383be8aa9180f49bef78c05508c85e3855855.patch
