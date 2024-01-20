From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/li/liba2i/package.nix
Date: Sat, 20 Jan 2024 12:54:34 +0000
Message-ID: <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
In-Reply-To: <282329@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329/commits/da5ded9873755aa9f4947d2da05e656349a9893c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/li/liba2i/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
index d3afe0a936d9..b24630302c4d 100644
--- a/pkgs/by-name/li/liba2i/package.nix
+++ b/pkgs/by-name/li/liba2i/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchgit {
     url = "git://www.alejandro-colomar.es/src/alx/alx/lib/liba2i.git";
-    rev = "0.6";
+    rev = finalAttrs.version;
     hash = "sha256-JrD1lU8LISeUSksncByQVnPY3IAdeknThewfork8Ma8=";
   };
 
