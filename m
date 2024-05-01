From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kanidm: move to by-name
Date: Wed, 01 May 2024 13:50:50 +0000
Message-ID: <308286.patch.9e0290f49acb@nixpkgs.nixlore.dev>
In-Reply-To: <308286@nixpkgs.nixlore.dev>
References: <308286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308286/commits/9e0290f49acb2b91b0c7509a837cd4f4d4a21963
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/Cargo.lock  | 6893 ++++++++++++++++++++++++++++
 pkgs/by-name/ka/kanidm/package.nix |  100 +
 pkgs/servers/kanidm/Cargo.lock     | 6893 ----------------------------
 pkgs/servers/kanidm/default.nix    |  100 -
 pkgs/top-level/all-packages.nix    |    2 -
 5 files changed, 6993 insertions(+), 6995 deletions(-)
 create mode 100644 pkgs/by-name/ka/kanidm/Cargo.lock
 create mode 100644 pkgs/by-name/ka/kanidm/package.nix
 delete mode 100644 pkgs/servers/kanidm/Cargo.lock
 delete mode 100644 pkgs/servers/kanidm/default.nix

[nixlore: this patch is 345078 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ka/kanidm/Cargo.lock b/pkgs/by-name/ka/kanidm/Cargo.lock
diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
diff --git a/pkgs/servers/kanidm/Cargo.lock b/pkgs/servers/kanidm/Cargo.lock
diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e0290f49acb2b91b0c7509a837cd4f4d4a21963.patch
