From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: 0.8.5 -> 0.9.0
Date: Fri, 02 Aug 2024 06:59:27 +0000
Message-ID: <331700.patch.fbf2069f6cf4@nixpkgs.nixlore.dev>
In-Reply-To: <331700@nixpkgs.nixlore.dev>
References: <331700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331700/commits/fbf2069f6cf4790d8feb259441380dce069ab820
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 2309acd9a9fc..c5384b2f85b1 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -24,7 +24,7 @@ let
   # See upstream issue for rocksdb 9.X support
   # https://github.com/stalwartlabs/mail-server/issues/407
   rocksdb = rocksdb_8_11;
-  version = "0.8.5";
+  version = "0.9.0";
 in
 rustPlatform.buildRustPackage {
   pname = "stalwart-mail";
@@ -34,11 +34,11 @@ rustPlatform.buildRustPackage {
     owner = "stalwartlabs";
     repo = "mail-server";
     rev = "v${version}";
-    hash = "sha256-Y28o4BIoGcakEY3ig4wNR0sI6YBoR6BQUhXWK7fA3qo=";
+    hash = "sha256-gup72jMm4+4PcHx0fUhiAW60zYd20BIPYzRTSxWN+vI=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-axLg7igmupGHU6xohDN+UIwaZB+vt02p9WIK+P9YkY8=";
+  cargoHash = "sha256-2koqqTRi07FcA6up3DxcfWK4XBAN1jAZ8datJw5BgGA=";
 
   patches = [
     # Remove "PermissionsStartOnly" from systemd service files,
