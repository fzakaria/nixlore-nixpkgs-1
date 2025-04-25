From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termbench-pro: unstable-2024-10-05 -> unstable-2025-01-01
Date: Fri, 25 Apr 2025 23:20:04 +0000
Message-ID: <401908.patch.cda806378333@nixpkgs.nixlore.dev>
In-Reply-To: <401908@nixpkgs.nixlore.dev>
References: <401908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401908/commits/cda80637833387e0e2d410839253009654bf6564
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termbench-pro/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/termbench-pro/package.nix b/pkgs/by-name/te/termbench-pro/package.nix
index b5139a1af97e..31a22abc6064 100644
--- a/pkgs/by-name/te/termbench-pro/package.nix
+++ b/pkgs/by-name/te/termbench-pro/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "termbench-pro";
-  version = "unstable-2024-10-05";
+  version = "unstable-2025-01-01";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "termbench-pro";
-    rev = "22a0c42f78dc2e522eb1089bf9976a9ff0ecdcad";
-    hash = "sha256-Yyvlu/yx/yGc9Ci9Pn098YfTdywLZEaowQZeLM4WGjQ";
+    rev = "3a39a4ad592047dee3038d8bfcce84215ac55032";
+    hash = "sha256-EvTHBPWLGm2FxEVOwMIXH4UW/15rbXPnxEnjMtSg4YM=";
   };
 
   # don't fetch glaze from CMakeLists.txt
