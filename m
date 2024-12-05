From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beeper: 1.109.1 -> 3.110.1
Date: Thu, 05 Dec 2024 02:34:38 +0000
Message-ID: <361944.patch.446ec4dc4ee9@nixpkgs.nixlore.dev>
In-Reply-To: <361944@nixpkgs.nixlore.dev>
References: <361944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361944/commits/446ec4dc4ee990977be4f11443f18232e4de6e68
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index c42d4a11f0e6..407a20b8433e 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -10,10 +10,10 @@
 }:
 let
   pname = "beeper";
-  version = "3.109.1";
+  version = "3.110.1";
   src = fetchurl {
-    url = "https://download.todesktop.com/2003241lzgn20jd/beeper-3.109.1-build-240923466rji1i4-x86_64.AppImage";
-    hash = "sha256-RXpoOgnoPmNID5Jx/lNxqsHsifFSS9dZzhjSu8kGtXc=";
+    url = "https://download.beeper.com/versions/3.110.1/linux/appImage/x64";
+    hash = "sha256-AwPYwA93zOxExxhkLpCUKsQC/ylKSAygdHBUjd5ZKZk=";
   };
   appimage = appimageTools.wrapType2 {
     inherit version pname src;
