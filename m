From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codux: 15.39.1 -> 15.40.0
Date: Wed, 25 Dec 2024 12:43:41 +0000
Message-ID: <368111.patch.addd8ee28134@nixpkgs.nixlore.dev>
In-Reply-To: <368111@nixpkgs.nixlore.dev>
References: <368111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368111/commits/addd8ee281346a87ff4f366cdfc264ffde97f09c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codux/package.nix b/pkgs/by-name/co/codux/package.nix
index 1a600ae0e10a..54e74f46cf90 100644
--- a/pkgs/by-name/co/codux/package.nix
+++ b/pkgs/by-name/co/codux/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "codux";
-  version = "15.39.1";
+  version = "15.40.0";
 
   src = fetchurl {
     url = "https://github.com/wixplosives/codux-versions/releases/download/${version}/Codux-${version}.x86_64.AppImage";
-    hash = "sha256-H+be1k8ecOJf6awrLrzVfniyFMSzEUUrRXPiUEtIVrc=";
+    hash = "sha256-HPpzlIpMieQbFJFFshGtKm7ztnZ8obnVEpJTETQekL8=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
