From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restinio: 0.6.19 -> 0.7.2
Date: Thu, 16 Nov 2023 15:35:19 +0000
Message-ID: <267907.patch.cc3772deff37@nixpkgs.nixlore.dev>
In-Reply-To: <267907@nixpkgs.nixlore.dev>
References: <267907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267907/commits/cc3772deff37450d1555aa2fc1c6061c24dc9c25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/restinio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/restinio/default.nix b/pkgs/development/libraries/restinio/default.nix
index 9472bd0a554e..c42fe1ee4631 100644
--- a/pkgs/development/libraries/restinio/default.nix
+++ b/pkgs/development/libraries/restinio/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "restinio";
-  version = "0.6.19";
+  version = "0.7.2";
 
   src = fetchurl {
     url = "https://github.com/Stiffstream/restinio/releases/download/v.${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-fyHuvrlm4XDWq1TpsZiskn1DkJASFzngN8D6O7NnskA=";
+    hash = "sha256-e6NmDM+Tfq5Vs1q6l9UA5gpTuvPyok7oegGy7W8sCPQ=";
   };
 
   sourceRoot = ".";
