From: "MrMe360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] devcontainers-cli: refactor remove acl entry option
Date: Fri, 01 Dec 2023 09:58:50 +0000
Message-ID: <271392.patch.80a0ddcd346d@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/80a0ddcd346d00632280d5fc6e635c7246330305
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/devcontainers-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
index d3188e312099..683bb806270f 100644
--- a/pkgs/development/tools/devcontainers-cli/default.nix
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
       require('$out/dist/spec-node/devContainersSpecCLI');
     EOF
 
-    chmod a+x $out/bin/devcontainer
+    chmod +x $out/bin/devcontainer
   '';
 
   meta = with lib; {
