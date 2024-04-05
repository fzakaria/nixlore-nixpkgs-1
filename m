From: "not_leader" <73873702+not-leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] qpakman: remove article from package description
Date: Fri, 05 Apr 2024 16:20:05 +0000
Message-ID: <301876.patch.a7a1932c0e44@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/a7a1932c0e44b4df7367aac210b46b900b4f7392
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/qp/qpakman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 56b9af90fe66..aefc428ffaf3 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://github.com/fhomolka/qpakman";
-    description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
+    description = "command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
     license = licenses.gpl2Plus;
     maintainers = [ ];
     platforms = platforms.unix;
