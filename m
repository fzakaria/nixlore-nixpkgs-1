From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alloy6: 6.0.0 -> 6.2.0
Date: Wed, 04 Jun 2025 15:16:33 +0000
Message-ID: <413945.patch.82bd6b2a7889@nixpkgs.nixlore.dev>
In-Reply-To: <413945@nixpkgs.nixlore.dev>
References: <413945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413945/commits/82bd6b2a78890f4a6d59c0ecddc4ef17bd9df8b4
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 312d10a60c62..170c1705bd34 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -71,12 +71,12 @@ in
 rec {
   alloy5 = generic {
     version = "5.1.0";
-    sha256 = "02k9khs4k5nc86x9pp5k3vcb0kiwdgcin46mlap4fycnr673xd53";
+    sha256 = "sha256-o7Q+jsmWeUeuotUQG9lrPE6w2B6z3Ju6QcyWSTScaQo=";
   };
 
   alloy6 = generic {
-    version = "6.0.0";
-    sha256 = "sha256-rA7mNxcu0DWkykMyfV4JwFmQqg0HOIcwjjD4jCRxNww=";
+    version = "6.2.0";
+    sha256 = "sha256-a4wctbyTvt/HxhQ1xOGrbmiKJC3HAqOUYo2amAHtt40=";
   };
 
   alloy = alloy5;
