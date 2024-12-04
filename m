From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expidus: move to flutter 3.24
Date: Wed, 04 Dec 2024 06:12:33 +0000
Message-ID: <361667.patch.dd19eff90b64@nixpkgs.nixlore.dev>
In-Reply-To: <361667@nixpkgs.nixlore.dev>
References: <361667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361667/commits/dd19eff90b6459296531c434886739386905bf2b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/expidus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/expidus/default.nix b/pkgs/desktops/expidus/default.nix
index 05cd356345e7..2072455e2f6d 100644
--- a/pkgs/desktops/expidus/default.nix
+++ b/pkgs/desktops/expidus/default.nix
@@ -1,10 +1,10 @@
 { callPackage, flutterPackages }:
 {
   calculator = callPackage ./calculator {
-    flutter = flutterPackages.v3_19;
+    flutter = flutterPackages.v3_24;
   };
 
   file-manager = callPackage ./file-manager {
-    flutter = flutterPackages.v3_19;
+    flutter = flutterPackages.v3_24;
   };
 }
