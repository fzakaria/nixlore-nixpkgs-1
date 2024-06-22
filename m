From: "Sofi" <sofi+git@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove soupglasses
Date: Sat, 22 Jun 2024 22:23:34 +0000
Message-ID: <321843.patch.19b882bd1d25@nixpkgs.nixlore.dev>
In-Reply-To: <321843@nixpkgs.nixlore.dev>
References: <321843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321843/commits/19b882bd1d2583dcd2548304eb6072be66d6752e
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the reintroduction of jonringer to the nixos project, an
induivudal who has been banned previously for his troublesome behaviour
against other community members, I think this is my signal to leave.

As this single action effectively undermines the past month's hard-fought
community efforts and its promised moderation and organizational reform,
I find myself unable to feel excited about being part of this
project any further.

Until we meet again.
---
 maintainers/maintainer-list.nix                     | 6 ------
 pkgs/applications/misc/ns-usbloader/default.nix     | 2 +-
 pkgs/applications/science/math/geogebra/default.nix | 2 +-
 pkgs/games/ferium/default.nix                       | 2 +-
 pkgs/tools/games/ps3iso-utils/default.nix           | 2 +-
 5 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fae32c930536..13e30ffef8e7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18827,12 +18827,6 @@
     githubId = 6277322;
     name = "Wei Tang";
   };
-  soupglasses = {
-    email = "sofi+git@mailbox.org";
-    github = "soupglasses";
-    githubId = 20756843;
-    name = "Sofi";
-  };
   soyouzpanda = {
     name = "soyouzpanda";
     email = "soyouzpanda@soyouzpanda.fr";
diff --git a/pkgs/applications/misc/ns-usbloader/default.nix b/pkgs/applications/misc/ns-usbloader/default.nix
index a97d3e6f9f88..c5989d118c38 100644
--- a/pkgs/applications/misc/ns-usbloader/default.nix
+++ b/pkgs/applications/misc/ns-usbloader/default.nix
@@ -99,7 +99,7 @@ maven.buildMavenPackage rec {
     description = pkgDescription;
     homepage = "https://github.com/developersu/ns-usbloader";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ soupglasses ];
+    maintainers = with maintainers; [ ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "ns-usbloader";
   };
diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 5fa4862bb9b4..5794631d2ff2 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -27,7 +27,7 @@ let
       calculus in one easy-to-use package.
     '';
     homepage = "https://www.geogebra.org/";
-    maintainers = with maintainers; [ sikmir soupglasses ];
+    maintainers = with maintainers; [ sikmir ];
     license = with licenses; [ gpl3 cc-by-nc-sa-30 geogebra ];
     sourceProvenance = with sourceTypes; [
       binaryBytecode
diff --git a/pkgs/games/ferium/default.nix b/pkgs/games/ferium/default.nix
index ea9a092d2ccb..0156c91572f1 100644
--- a/pkgs/games/ferium/default.nix
+++ b/pkgs/games/ferium/default.nix
@@ -42,6 +42,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "ferium";
     homepage = "https://github.com/gorilla-devs/ferium";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ leo60228 soupglasses ];
+    maintainers = with maintainers; [ leo60228 ];
   };
 }
diff --git a/pkgs/tools/games/ps3iso-utils/default.nix b/pkgs/tools/games/ps3iso-utils/default.nix
index 63093b59b2cc..6a14d7e5c750 100644
--- a/pkgs/tools/games/ps3iso-utils/default.nix
+++ b/pkgs/tools/games/ps3iso-utils/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     description = "Estwald's PS3ISO utilities";
     homepage = "https://github.com/bucanero/ps3iso-utils";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ soupglasses ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 }
