From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onionshare: add setuptools dependency
Date: Wed, 14 Feb 2024 23:00:40 +0000
Message-ID: <288897.patch.b00f6f95c1fc@nixpkgs.nixlore.dev>
In-Reply-To: <288897@nixpkgs.nixlore.dev>
References: <288897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288897/commits/b00f6f95c1fcc84f7135665e4d17a311a698c1a1
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 9c28571d789f..88c7683f235b 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -25,6 +25,7 @@
 , tor
 , obfs4
 , snowflake
+, setuptools
 }:
 
 let
@@ -92,6 +93,7 @@ rec {
       pynacl
       requests
       unidecode
+      setuptools
     ];
 
     buildInputs = [
