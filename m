From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] feat: Set npmBuildScript to build electron
Date: Wed, 09 Jul 2025 06:42:58 +0000
Message-ID: <423710.patch.5259f02e49c5@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/5259f02e49c5949ff19d11b75146c0e7f5dc7d36
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index a479df222c3e..523197246ee0 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -48,6 +48,8 @@ buildNpmPackage (finalAttrs: {
     npm_config_nodedir = "${nodejs}";
   };
 
+  npmBuildScript = "build:electron";
+
   # [Long] Description summarised manually from following 3 pages:
   # https://eclipsesource.com/blogs/2018/06/20/welcome-at-eclipse-theia/
   # https://eclipsesource.com/blogs/2024/07/12/vs-code-vs-theia-ide/
