From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot: remove unused dependency in test
Date: Fri, 11 Jul 2025 02:19:09 +0000
Message-ID: <424209.patch.d13431826f67@nixpkgs.nixlore.dev>
In-Reply-To: <424209@nixpkgs.nixlore.dev>
References: <424209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424209/commits/d13431826f67768f17d3acfc7eef2672eb647670
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 40a4682bfd00..6e2ae927ec9a 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -444,8 +444,6 @@ let
                       [[ $message == "Project \`UnnamedProject.csproj\` added to the solution." ]]
                     '';
 
-                    exportTemplate = pkg.export-template;
-
                     buildPhase = ''
                       runHook preBuild
 
