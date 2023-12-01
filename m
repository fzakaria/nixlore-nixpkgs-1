From: "MrMe360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] devcontainers-cli: refactor keep description on one line
Date: Fri, 01 Dec 2023 09:58:51 +0000
Message-ID: <271392.patch.eda3ad66cada@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/eda3ad66cada16f48cc09bfcb6f624f96f0c0087
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/devcontainers-cli/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
index 683bb806270f..f26c1d1617f9 100644
--- a/pkgs/development/tools/devcontainers-cli/default.nix
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -39,8 +39,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://containers.dev";
-    description = "A reference implementation for the specification that \
-      can create and configure a dev container from a devcontainer.json";
+    description = "A reference implementation for the specification that can create and configure a dev container from a devcontainer.json";
     license = licenses.mit;
     platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
     maintainers = with maintainers; [ mr360 ];
