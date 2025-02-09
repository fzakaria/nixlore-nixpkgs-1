From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liboggz: 1.1.1 -> 1.1.2
Date: Sun, 09 Feb 2025 13:03:55 +0000
Message-ID: <380627.patch.a02b96e22237@nixpkgs.nixlore.dev>
In-Reply-To: <380627@nixpkgs.nixlore.dev>
References: <380627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380627/commits/a02b96e22237594d4a837035a85ab8722666572c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboggz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liboggz/package.nix b/pkgs/by-name/li/liboggz/package.nix
index 47778a5181ff..694458f95b19 100644
--- a/pkgs/by-name/li/liboggz/package.nix
+++ b/pkgs/by-name/li/liboggz/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liboggz";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/liboggz/${pname}-${version}.tar.gz";
-    sha256 = "0nj17lhnsw4qbbk8jy4j6a78w6v2llhqdwq46g44mbm9w2qsvbvb";
+    sha256 = "sha256-yX5PunlUqfr3ndz0Bpksb3uwIU6W1JV6B6L9oCZeWrI=";
   };
 
   propagatedBuildInputs = [ libogg ];
