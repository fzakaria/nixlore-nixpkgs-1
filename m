From: "MrMe360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] devcontainers-cli: refactor remove unused nativeBuildInputs
Date: Fri, 01 Dec 2023 09:58:52 +0000
Message-ID: <271392.patch.09c7fc89fc9b@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/09c7fc89fc9bc39687d16379c4c5d4d961afc3f8
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/devcontainers-cli/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
index f26c1d1617f9..e8e38be23371 100644
--- a/pkgs/development/tools/devcontainers-cli/default.nix
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -17,8 +17,6 @@ stdenv.mkDerivation {
     url = "https://registry.npmjs.org/@devcontainers/cli/-/cli-${version}.tgz";
   };
 
-  nativeBuildInputs = [ ];
-
   dontBuild = true;
   dontConfigure = true;
 
