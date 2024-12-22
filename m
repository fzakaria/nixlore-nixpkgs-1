From: =?utf-8?q?Martin_L=C3=B6per?= <martin.loeper@nesto-software.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: formatting
Date: Sun, 22 Dec 2024 00:16:07 +0000
Message-ID: <367244.patch.c781dc915a88@nixpkgs.nixlore.dev>
In-Reply-To: <367244@nixpkgs.nixlore.dev>
References: <367244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367244/commits/c781dc915a88ed79a18be9aacbd249fa3ee4e4be
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index ad1ea1c9f985..34d68055f8b8 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -1,4 +1,4 @@
-{ 
+{
   stdenv,
   callPackage,
   fetchurl,
@@ -43,8 +43,7 @@ let
 
 in
 if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix
-  {
+  callPackage ./darwin.nix {
     inherit
       pname
       version
