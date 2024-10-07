From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffon: 2.0.3 -> 2.1.0
Date: Mon, 07 Oct 2024 14:45:10 +0000
Message-ID: <347100.patch.1ddcbb7c04f0@nixpkgs.nixlore.dev>
In-Reply-To: <347100@nixpkgs.nixlore.dev>
References: <347100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347100/commits/1ddcbb7c04f02e1fb33a14ab07cc922e62d05a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
index 6184aa0ac3ad..f7c33bc22b98 100644
--- a/pkgs/by-name/mu/muffon/package.nix
+++ b/pkgs/by-name/mu/muffon/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "muffon";
-  version = "2.0.3";
+  version = "2.1.0";
   src = fetchurl {
     url = "https://github.com/staniel359/muffon/releases/download/v${version}/muffon-${version}-linux-x86_64.AppImage";
-    hash = "sha256-2eLe/xvdWcOcUSE0D+pMOcOYCfFVEyKO13LiaJiZgX0=";
+    hash = "sha256-GT91MLjBWsbk9P5fsIxlYUNziAPsdvMSPq9bLL3rKDw=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname src version; };
 in
