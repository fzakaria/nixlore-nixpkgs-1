From: "not_leader" <73873702+not-leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] qpakman: remove empty meta.longDescription
Date: Fri, 05 Apr 2024 16:19:59 +0000
Message-ID: <301876.patch.c7ba1ea18c1d@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/c7ba1ea18c1d7f0737836c758fae443d3a17d96c
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jchv <john@jchw.io>
---
 pkgs/by-name/qp/qpakman/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
index 7d6796aac1de..979ae669134b 100644
--- a/pkgs/by-name/qp/qpakman/package.nix
+++ b/pkgs/by-name/qp/qpakman/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://github.com/fhomolka/qpakman";
     description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
-    longDescription = '''';
     license = licenses.gpl2Plus;
     maintainers = [ ];
     platforms = platforms.unix;
