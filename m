From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2025-02-16 -> 0-unstable-2025-03-02
Date: Tue, 04 Mar 2025 22:21:54 +0000
Message-ID: <387122.patch.c1ad7af57479@nixpkgs.nixlore.dev>
In-Reply-To: <387122@nixpkgs.nixlore.dev>
References: <387122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387122/commits/c1ad7af57479914b90edde5b2ac277610d809a31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index b65b357de558..f2b324e50411 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2025-02-16";
+  version = "0-unstable-2025-03-02";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "6a9e1e2913c85edc21f4554b49089668f19cc924";
-    hash = "sha256-Lb7IawTn/JKm/UF8ArwYalJGzX0yZwhKden5e2TlBeI=";
+    rev = "f172389273a0ab35f703a6ab267c737d28ab7ec5";
+    hash = "sha256-YmtH5KtPeTDR8imQkTriJx5sD9cS5Tqp6Yjri/I+q3Y=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
