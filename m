From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jupyter: fix typos
Date: Tue, 14 Jan 2025 15:21:57 +0000
Message-ID: <373757.patch.b70ee4bd2e34@nixpkgs.nixlore.dev>
In-Reply-To: <373757@nixpkgs.nixlore.dev>
References: <373757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373757/commits/b70ee4bd2e34d817a7692c0b901dc84e0fcdfd0e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/jupyter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 7caa948795ff..e6c05dd56884 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -61,10 +61,10 @@ in
           pkgs.python3.pkgs.playwright
         ]
       '';
-      description = ''Extra packages to be available in the jupyter runtime enviroment'';
+      description = "Extra packages to be available in the jupyter runtime environment";
     };
     extraEnvironmentVariables = lib.mkOption {
-      description = ''Extra enviroment variables to be set in the runtime context of jupyter notebook'';
+      description = "Extra environment variables to be set in the runtime context of jupyter notebook";
       default = { };
       example = lib.literalExpression ''
         {
