From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mockoon: 9.1.0 -> 9.2.0
Date: Wed, 12 Mar 2025 19:59:11 +0000
Message-ID: <389343.patch.2df8b29c09b6@nixpkgs.nixlore.dev>
In-Reply-To: <389343@nixpkgs.nixlore.dev>
References: <389343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389343/commits/2df8b29c09b6345644cc6ff68f82606b71c61c4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mockoon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index 4c2e7ef755a2..d4ab6f5675e2 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mockoon";
-  version = "9.1.0";
+  version = "9.2.0";
 
   src = fetchurl {
     url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
-    hash = "sha256-54E8o8m192yVuuLu3n4I9KRsC5h1UYBZ/1m0n5vGSdY=";
+    hash = "sha256-RG5TeqYfgYYJM492dAhObExf8Qmvk06HXgAQziYC3rY=";
   };
 
   appimageContents = appimageTools.extractType2 {
