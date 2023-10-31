From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: 3.5.2 -> 3.6.0
Date: Tue, 31 Oct 2023 02:50:27 +0000
Message-ID: <264504.patch.0da7c0350c46@nixpkgs.nixlore.dev>
In-Reply-To: <264504@nixpkgs.nixlore.dev>
References: <264504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264504/commits/0da7c0350c4674e063467c9958f8351afb10694c
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 1f3f0765db2b..f64e261d052f 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "unityhub";
-  version = "3.5.2";
+  version = "3.6.0";
 
   src = fetchurl {
     url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/unityhub-amd64-${version}.deb";
-    sha256 = "sha256-MiehcBs+Egfen7MzkzzWxLuTrWrHkqIj1y47sPI3Y74=";
+    sha256 = "sha256-6Y6uF9Zs9jYEGCoGA790//MKRzi2P1uwuy6vaFwkrtg=";
   };
 
   nativeBuildInputs = [
