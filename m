From: "Sokhibjon Orzikulov" <sakhib@orzklv.uz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e-imzo: 4.64 -> 4.71
Date: Thu, 27 Mar 2025 21:28:24 +0000
Message-ID: <393830.patch.ee688c4d5dbc@nixpkgs.nixlore.dev>
In-Reply-To: <393830@nixpkgs.nixlore.dev>
References: <393830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393830/commits/ee688c4d5dbc7e7d6c6c815bafa092a36b7c31a4
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
index f36338c2ebad..bc4fc51ae611 100644
--- a/pkgs/by-name/e-/e-imzo/package.nix
+++ b/pkgs/by-name/e-/e-imzo/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "e-imzo";
-  version = "4.64";
+  version = "4.71";
 
   src = fetchurl {
     url = "https://dls.yt.uz/E-IMZO-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-ej99PJrO9ufJ8+VlC/HpfvS/bGBtKqUWcsRyiZRlU4c=";
+    hash = "sha256-sV/xcUaBSqJw0QHkXcbkn5nsm2iL3zTt0Uoa2O/H64A=";
   };
 
   installPhase = ''
