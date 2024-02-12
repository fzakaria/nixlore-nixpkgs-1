From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] megapixels: move to new upstream repo
Date: Mon, 12 Feb 2024 13:31:29 +0000
Message-ID: <288292.patch.8f92ea094a2d@nixpkgs.nixlore.dev>
In-Reply-To: <288292@nixpkgs.nixlore.dev>
References: <288292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288292/commits/8f92ea094a2d8f0ee6bf0a5680e539070cb0b83a
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old repository at https://gitlab.com/postmarketOS/megapixels was archived recently and replaced with https://gitlab.com/megapixels-org/Megapixels.
---
 pkgs/by-name/me/megapixels/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
index 6f90a2348eaa..97ff59b9dbcc 100644
--- a/pkgs/by-name/me/megapixels/package.nix
+++ b/pkgs/by-name/me/megapixels/package.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.7.0";
 
   src = fetchFromGitLab {
-    owner = "postmarketOS";
-    repo = "megapixels";
+    owner = "megapixels-org";
+    repo = "Megapixels";
     rev = finalAttrs.version;
     hash = "sha256-ejTCYZMDkqz8P3vroq8XAl+pUGgcS56cm3tzOTE3rfc=";
   };
@@ -68,8 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "GTK4 camera application that knows how to deal with the media request api";
-    homepage = "https://gitlab.com/postmarketOS/megapixels";
-    changelog = "https://gitlab.com/postmarketOS/megapixels/-/tags/${finalAttrs.version}";
+    homepage = "https://gitlab.com/megapixels-org/Megapixels";
+    changelog = "https://gitlab.com/megapixels-org/Megapixels/-/tags/${finalAttrs.version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ dotlambda Luflosi ];
     platforms = platforms.linux;
