From: "Alexander Trost" <galexrt@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-remix-gtk: 20220627 -> 20240730
Date: Sat, 24 Aug 2024 12:57:44 +0000
Message-ID: <337009.patch.a6dd104efedc@nixpkgs.nixlore.dev>
In-Reply-To: <337009@nixpkgs.nixlore.dev>
References: <337009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337009/commits/a6dd104efedc4ee9568136b5d0a8435e2e3de941
X-GitHub-Login: galexrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander Trost <galexrt@googlemail.com>
---
 pkgs/data/themes/flat-remix-gtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/flat-remix-gtk/default.nix b/pkgs/data/themes/flat-remix-gtk/default.nix
index a569a3758357..4fb37d2cba86 100644
--- a/pkgs/data/themes/flat-remix-gtk/default.nix
+++ b/pkgs/data/themes/flat-remix-gtk/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flat-remix-gtk";
-  version = "20220627";
+  version = "20240730";
 
   src = fetchFromGitHub {
     owner = "daniruiz";
     repo = pname;
     rev = version;
-    sha256 = "sha256-z/ILu8UPbyEN/ejsxZ3CII3y3dI04ZNa1i6nyjKFis8=";
+    sha256 = "sha256-EWe84bLG14RkCNbHp0S5FbUQ5/Ye/KbCk3gPTsGg9oQ=";
   };
 
   dontBuild = true;
