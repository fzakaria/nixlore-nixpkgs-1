From: "Tochi4h4" <74688871+Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvmd: init at 23.4.0
Date: Sat, 13 Apr 2024 02:14:42 +0000
Message-ID: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
In-Reply-To: <303758@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758/commits/c719f6479720d148f965be8ac623fc7a7d3d3945
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <wolfgangwalther@users.noreply.github.com>
---
 pkgs/by-name/gv/gvmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
index 22c101624a54..11bf1daa5cb9 100644
--- a/pkgs/by-name/gv/gvmd/package.nix
+++ b/pkgs/by-name/gv/gvmd/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace src/sql_pg.c \
-      --replace-fail "#include <postgresql/libpq-fe.h>" "#include <${postgresql}/include/libpq-fe.h>"
+      --replace-fail "#include <postgresql/libpq-fe.h>" "#include <libpq-fe.h>"
     substituteInPlace doc/CMakeLists.txt \
       --replace-fail "share/doc/gvm/html/" "\''${GMP_DIR}/doc/gvm/html/" \
       --replace-fail "share/man/man8/" "\''${GVMD_MAN_DIR}/man/man8/"
