From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liboggz: 1.1.2 -> 1.1.3
Date: Thu, 20 Mar 2025 04:51:30 +0000
Message-ID: <391474.patch.1deeb5d60f3b@nixpkgs.nixlore.dev>
In-Reply-To: <391474@nixpkgs.nixlore.dev>
References: <391474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391474/commits/1deeb5d60f3bcae0b4e3fde6ac2c2fd9caf1e44b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboggz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liboggz/package.nix b/pkgs/by-name/li/liboggz/package.nix
index 694458f95b19..d2b5d4905686 100644
--- a/pkgs/by-name/li/liboggz/package.nix
+++ b/pkgs/by-name/li/liboggz/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liboggz";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/liboggz/${pname}-${version}.tar.gz";
-    sha256 = "sha256-yX5PunlUqfr3ndz0Bpksb3uwIU6W1JV6B6L9oCZeWrI=";
+    sha256 = "sha256-JGbQO2fvC8ug4Q+zUtGp/9n5aRFlerzjy7a6Qpxlbi8=";
   };
 
   propagatedBuildInputs = [ libogg ];
