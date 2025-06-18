From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] fcitx5-anthy: 5.1.6 -> 5.1.7
Date: Wed, 18 Jun 2025 12:04:18 +0000
Message-ID: <417815.patch.fbdda4b27a35@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815/commits/fbdda4b27a35c4a6feb8d3984b19a224858c4276
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
index 2b73d1f179c8..40fca5e8278a 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-anthy";
-  version = "5.1.6";
+  version = "5.1.7";
 
   src = fetchurl {
     url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
-    hash = "sha256-XIgzYHiSE/PHNGUt68IZXKahPwYOZ3O0bq/KO1MrnCI=";
+    hash = "sha256-lY5GFbeIee7u1NsLbkYt6BvST9lidvZLpaylL0wE2+0=";
   };
 
   nativeBuildInputs = [
