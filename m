From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmm: 5.4.2 -> 5.4.4
Date: Wed, 09 Jul 2025 12:50:54 +0000
Message-ID: <423771.patch.42072f4a8360@nixpkgs.nixlore.dev>
In-Reply-To: <423771@nixpkgs.nixlore.dev>
References: <423771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423771/commits/42072f4a8360f0229b64270cfdcd29e09fc0b499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmm/package.nix b/pkgs/by-name/gm/gmm/package.nix
index 051c413fced8..3118fdfc76e4 100644
--- a/pkgs/by-name/gm/gmm/package.nix
+++ b/pkgs/by-name/gm/gmm/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gmm";
-  version = "5.4.2";
+  version = "5.4.4";
 
   src = fetchurl {
     url = "mirror://savannah/getfem/stable/${pname}-${version}.tar.gz";
-    sha256 = "sha256-UgbnMmQ/aTQQkCiy8XNmDywu3LDuJpIo1pSsym4iyIo=";
+    sha256 = "sha256-FesZQwEbkmZaqzsC7PPO3hz4nqFakAb4HyuizWYqoCs=";
   };
 
   meta = with lib; {
