From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update maintainers/scripts/pluginupdate.py
Date: Thu, 19 Oct 2023 22:13:32 +0000
Message-ID: <262156.patch.2c0e5f87c536@nixpkgs.nixlore.dev>
In-Reply-To: <262156@nixpkgs.nixlore.dev>
References: <262156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262156/commits/2c0e5f87c536acd3b6e0baf7c62f2e87821bfb22
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Jakobi <mrcjkb89@outlook.com>
---
 maintainers/scripts/pluginupdate.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index be3d2efdd8e1..44a445875d91 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -798,7 +798,7 @@ def update_plugins(editor: Editor, args):
                    f"{editor.attr_path}: updated the {updated}", [args.outfile]
                    )
         except git.InvalidGitRepositoryError as e:
-            print("Not in a git repository:", e)
+            print(f"Not in a git repository: {e}", file=sys.stderr)
             sys.exit(1)
 
     if redirects:
