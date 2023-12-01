From: "lcscosta" <lcscosta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Moved folder to by-name base folder
Date: Fri, 01 Dec 2023 17:43:34 +0000
Message-ID: <271493.patch.e89c6a240469@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/e89c6a24046903dacd81004ffde6fecf37f611ca
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en-croissant/Cargo.lock     | 5707 ----------------------
 pkgs/by-name/en-croissant/default.nix    |  110 -
 pkgs/by-name/en/en-croissant/Cargo.lock  | 5707 ++++++++++++++++++++++
 pkgs/by-name/en/en-croissant/default.nix |  110 +
 pkgs/top-level/all-packages.nix          |    2 +-
 5 files changed, 5818 insertions(+), 5818 deletions(-)
 delete mode 100644 pkgs/by-name/en-croissant/Cargo.lock
 delete mode 100644 pkgs/by-name/en-croissant/default.nix
 create mode 100644 pkgs/by-name/en/en-croissant/Cargo.lock
 create mode 100644 pkgs/by-name/en/en-croissant/default.nix

[nixlore: this patch is 295159 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/en-croissant/Cargo.lock b/pkgs/by-name/en-croissant/Cargo.lock
diff --git a/pkgs/by-name/en-croissant/default.nix b/pkgs/by-name/en-croissant/default.nix
diff --git a/pkgs/by-name/en/en-croissant/Cargo.lock b/pkgs/by-name/en/en-croissant/Cargo.lock
diff --git a/pkgs/by-name/en/en-croissant/default.nix b/pkgs/by-name/en/en-croissant/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e89c6a24046903dacd81004ffde6fecf37f611ca.patch
