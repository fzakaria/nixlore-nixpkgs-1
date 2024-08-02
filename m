From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tetgen: enable on all unix platforms
Date: Fri, 02 Aug 2024 22:18:59 +0000
Message-ID: <331864.patch.b680e6f51d29@nixpkgs.nixlore.dev>
In-Reply-To: <331864@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864/commits/b680e6f51d29bffda276edb2831c92b13767834c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/geometry/tetgen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/geometry/tetgen/default.nix b/pkgs/applications/science/geometry/tetgen/default.nix
index dce56dc4e17d..e64941f4243a 100644
--- a/pkgs/applications/science/geometry/tetgen/default.nix
+++ b/pkgs/applications/science/geometry/tetgen/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     mainProgram = "tetgen";
     homepage = "http://tetgen.org/";
     license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
