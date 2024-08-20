From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] pixelflasher: 7.9.2.4 -> 7.11.1.0
Date: Tue, 20 Aug 2024 23:06:40 +0000
Message-ID: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/e5c477ab573557af6a74942be1bc57d3fb1766a3
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 0050e02779b3..6bed254e5f8e 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixelflasher";
-  version = "7.9.2.4";
+  version = "7.11.1.0";
 
   src = fetchFromGitHub {
     owner = "badabing2005";
     repo = "PixelFlasher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bksTk6Zbj8/4FQ7gUGXfJa+kkJE/bFbJF7A4AY6zIRk=";
+    hash = "sha256-1h0rHiYi3buLZjWFjJoTDWckeEBtZwFVRNscS3wsD3o=";
   };
 
   nativeBuildInputs = [
