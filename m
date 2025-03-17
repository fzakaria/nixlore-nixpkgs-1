From: "TrollMii" <140972023+TrollMii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] Update pkgs/top-level/all-packages.nix
Date: Mon, 17 Mar 2025 13:58:28 +0000
Message-ID: <390678.patch.40c8addcaff6@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/40c8addcaff643f8e057c82aabd334b4209ed7ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d1157bf66b2..ae79b42a313c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,9 +964,6 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../by-name/is/isobiscuit/package.nix {
-    buildPythonPackage = python3Packages.buildPythonPackage;
-  };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
