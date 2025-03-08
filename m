From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Sat, 08 Mar 2025 18:09:21 +0000
Message-ID: <388259.patch.088064114766@nixpkgs.nixlore.dev>
In-Reply-To: <388259@nixpkgs.nixlore.dev>
References: <388259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388259/commits/0880641147669eaa13bedcc2349c2ddf8bb8484c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb570c8384fe..4d1157bf66b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -964,7 +964,7 @@ with pkgs;
   };
 
   alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
-  isobiscuit = callPackage ../by-name/is/isobiscuit {
+  isobiscuit = callPackage ../by-name/is/isobiscuit/package.nix {
     buildPythonPackage = python3Packages.buildPythonPackage;
   };
 
