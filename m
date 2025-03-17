From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Mon, 17 Mar 2025 08:25:23 +0000
Message-ID: <390605.patch.b08458eb394a@nixpkgs.nixlore.dev>
In-Reply-To: <390605@nixpkgs.nixlore.dev>
References: <390605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390605/commits/b08458eb394a4230b19de2bc488175370af9105d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 718d03b4ba8e..b94faf6e4062 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,9 +964,7 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../tools/virtualization/isobiscuit {
-    buildPythonPackage = python3Packages.buildPythonPackage;
-  };
+  isobiscuit = callPackage ../tools/virtualization/isobiscuit { };
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
