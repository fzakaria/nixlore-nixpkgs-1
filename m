From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] twm: 0.12.3 -> 0.13.0
Date: Fri, 08 Nov 2024 22:41:55 +0000
Message-ID: <354622.patch.082082957ce7@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/082082957ce7052d3836283bfdb2f49c34dcd88b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twm/package.nix b/pkgs/by-name/tw/twm/package.nix
index 79f27b56fdd3..f57a107afb79 100644
--- a/pkgs/by-name/tw/twm/package.nix
+++ b/pkgs/by-name/tw/twm/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "twm";
-  version = "0.12.3";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "vinnymeller";
     repo = "twm";
     tag = "v${version}";
-    hash = "sha256-Hta9IvPViZFEiR+RXRmlPRwIu10D9B5dbXzhflxzBhY=";
+    hash = "sha256-GJTy0uIYALp3tp/ZO+zEQoQk8fF/5R8jbWBy92ID7aU=";
   };
 
-  cargoHash = "sha256-buiU+umHqyZ/3YoW2+5QpmF9AGEuNUihro5PFuWFSH4=";
+  cargoHash = "sha256-ctpYZCVGGrnS7eHeia0NnK1uc0rLi8GpmmBhAIz5WzY=";
 
   nativeBuildInputs = [
     pkg-config
