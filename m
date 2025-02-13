From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: unstable-2023-04-28 -> unstable-2025-02-12
Date: Thu, 13 Feb 2025 08:45:01 +0000
Message-ID: <381684.patch.5785989193c8@nixpkgs.nixlore.dev>
In-Reply-To: <381684@nixpkgs.nixlore.dev>
References: <381684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381684/commits/5785989193c8d810cc1758a47e73a24823e021b9
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/as/asmjit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index c8a795e959be..5a53add5099d 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "unstable-2023-04-28";
+  version = "unstable-2025-02-12";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "3577608cab0bc509f856ebf6e41b2f9d9f71acc4";
-    hash = "sha256-EIfSruaM2Z64XOYAeEaf/wFy6/7UO6Sth487R1Q0yhI=";
+    rev = "029075b84bf0161a761beb63e6eda519a29020db";
+    hash = "sha256-/9F1rFNPwJUrVOVeK9sIA+Q7UrqQpQy8T6g4ywcoJc8=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +34,6 @@ stdenv.mkDerivation {
     '';
     homepage = "https://asmjit.com/";
     license = licenses.zlib;
-    maintainers = with maintainers; [ nikstur ];
+    maintainers = with maintainers; [ thillux ];
   };
 }
