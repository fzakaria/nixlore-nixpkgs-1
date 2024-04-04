From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/misc/pgmodeler/default.nix
Date: Thu, 04 Apr 2024 11:07:14 +0000
Message-ID: <301513.patch.4909d05aaabc@nixpkgs.nixlore.dev>
In-Reply-To: <301513@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513/commits/4909d05aaabc6ea8a5ce869cde2501e359ceb1d2
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/applications/misc/pgmodeler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
index ae9e9d87c207..ebe364dfb3eb 100644
--- a/pkgs/applications/misc/pgmodeler/default.nix
+++ b/pkgs/applications/misc/pgmodeler/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  dontWrapQtApps = lib.optional stdenv.isDarwin true;
+  dontWrapQtApps = stdenv.isDarwin;
 
   meta = with lib; {
     description = "A database modeling tool for PostgreSQL";
