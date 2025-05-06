From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 118.0.5461.60 -> 119.0.5497.40
Date: Tue, 06 May 2025 01:00:02 +0000
Message-ID: <404529.patch.20703bbff29e@nixpkgs.nixlore.dev>
In-Reply-To: <404529@nixpkgs.nixlore.dev>
References: <404529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404529/commits/20703bbff29e9c6d60c42a06e800896b19c4388c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
index a18655c63acb..22a62bd5d639 100644
--- a/pkgs/by-name/op/opera/package.nix
+++ b/pkgs/by-name/op/opera/package.nix
@@ -52,11 +52,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "118.0.5461.60";
+  version = "119.0.5497.40";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-SApVqrMeOrpw9GDMwBgpxMfSgMXJS1YV2bPx+KXBY/4=";
+    hash = "sha256-s0lagfVeH6UNI+qRwgWt3cFnMnFI4k6V45Ub7cbraFk=";
   };
 
   nativeBuildInputs = [
