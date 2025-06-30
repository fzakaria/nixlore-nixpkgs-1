From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] docs: Add TODO to parametrise fetch nodeHeaders
Date: Mon, 30 Jun 2025 15:14:28 +0000
Message-ID: <421273.patch.1a26934e709d@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/1a26934e709dfdba3b8b107969cb189ca7d83521
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index ee5c0bf7569e..5ee9a6e9831a 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation rec {
 
   nodeHeaders = fetchurl {
     url = "https://www.electronjs.org/headers/v30.1.2/node-v30.1.2-headers.tar.gz";
+    # TODO: Programatise the version used:  ~~~^         ~~~^
     hash = "sha256-YtDOBBC6rn60rWDRXKBFa1U+p5VUyeYZpijiPBACYdw=";
   };
 
