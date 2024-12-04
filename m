From: "nbCloud91" <73609114+nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] morewaita-icon-theme: 45 -> 47.1
Date: Wed, 04 Dec 2024 16:42:21 +0000
Message-ID: <361807.patch.aa80dc9fb6be@nixpkgs.nixlore.dev>
In-Reply-To: <361807@nixpkgs.nixlore.dev>
References: <361807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361807/commits/aa80dc9fb6bed2a44274d2d4bcbf9adc272743dd
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morewaita-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 77ca0a63f023..ac503a3d2610 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "morewaita-icon-theme";
-  version = "47.1";
+  version = "47.2";
 
   src = fetchFromGitHub {
     owner = "somepaulo";
     repo = "MoreWaita";
     rev = "${version}";
-    hash = "sha256-/ANzNQi+H2UzRlLrMBBMxEA/TGNpCwf8lNn6sHEKfQE=";
+    hash = "sha256-LvkYLY8PYajCb1x1p0HfpKoMq+t4XwH/w9Hvy9YXzk0=";
   };
 
   nativeBuildInputs = [
