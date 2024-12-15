From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: add hicolor-icon-theme
Date: Sun, 15 Dec 2024 18:47:19 +0000
Message-ID: <365411.patch.c81d485918a1@nixpkgs.nixlore.dev>
In-Reply-To: <365411@nixpkgs.nixlore.dev>
References: <365411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365411/commits/c81d485918a1420bf26008121f718fb8c5110eac
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index ffbd79700933..c23668a5a975 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pkg-config,
 
+  hicolor-icon-theme,
   jsoncpp,
   libarchive,
   libcpr,
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
+      hicolor-icon-theme
       jsoncpp
       libarchive
       libcpr
