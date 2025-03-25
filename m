From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unshield: 1.5.1 -> 1.6.2
Date: Tue, 25 Mar 2025 02:37:54 +0000
Message-ID: <392948.patch.716f63e0df28@nixpkgs.nixlore.dev>
In-Reply-To: <392948@nixpkgs.nixlore.dev>
References: <392948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392948/commits/716f63e0df28291c2d5dc27ca6e8de924bac8f39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unshield/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unshield/package.nix b/pkgs/by-name/un/unshield/package.nix
index e3f2ff9be845..cbcfe71b52d0 100644
--- a/pkgs/by-name/un/unshield/package.nix
+++ b/pkgs/by-name/un/unshield/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "unshield";
-  version = "1.5.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "twogood";
     repo = "unshield";
     rev = version;
-    sha256 = "1p2inn93svm83kr5p0j1al0rx47f1zykmagxsblgy04gi942iza3";
+    sha256 = "sha256-CYlrPwNPneJIwvQCnzyfi6MZiXoflMDfUDCRL79+yBk=";
   };
 
   nativeBuildInputs = [ cmake ];
