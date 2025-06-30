From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] refac(env): Move DEBUG var up one line
Date: Mon, 30 Jun 2025 15:14:26 +0000
Message-ID: <421273.patch.ba79211b30a8@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/ba79211b30a8e9efef7f0bb1bb59cbdd91a8846b
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index 6e606de8c15d..d8448bcfdb30 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
   };
 
   env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     # DEBUG = "electron-rebuild";
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     npm_config_tarball = "${nodeHeaders}";
   };
 
