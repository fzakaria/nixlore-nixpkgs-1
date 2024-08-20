From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/85] lilo: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:29:42 +0000
Message-ID: <336195.patch.616d4407011c@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/616d4407011c9fa60ea0733873489bec4027ec45
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lilo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lilo/default.nix b/pkgs/tools/misc/lilo/default.nix
index 17b485ca8da6..0eb8d563373a 100644
--- a/pkgs/tools/misc/lilo/default.nix
+++ b/pkgs/tools/misc/lilo/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "lilo";
   version = "24.2";
   src = fetchurl {
-    url = "https://www.joonet.de/lilo/ftp/sources/${pname}-${version}.tar.gz";
+    url = "https://www.joonet.de/lilo/ftp/sources/lilo-${version}.tar.gz";
     hash = "sha256-4VjxneRWDJNevgUHwht5v/F2GLkjDYB2/oxf/5/b1bE=";
   };
   nativeBuildInputs = [ dev86 sharutils ];
