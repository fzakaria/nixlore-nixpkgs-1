From: "joyanhui" <joyanhui@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix code-windsurf package maintainers
Date: Sat, 08 Feb 2025 07:02:51 +0000
Message-ID: <380284.patch.9c715b2220be@nixpkgs.nixlore.dev>
In-Reply-To: <380284@nixpkgs.nixlore.dev>
References: <380284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380284/commits/9c715b2220beff21d1c59c71be28da86c2d01487
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-windsurf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-windsurf/package.nix b/pkgs/by-name/co/code-windsurf/package.nix
index 52c2d5288ae3..72bead633985 100644
--- a/pkgs/by-name/co/code-windsurf/package.nix
+++ b/pkgs/by-name/co/code-windsurf/package.nix
@@ -30,7 +30,7 @@ callPackage (pkgs.path + "/pkgs/applications/editors/vscode/generic.nix") {
       "x86_64-linux"
     ];
     mainProgram = "windsurf";
-    maintainers = [ "joyanhui@qq.com" ];
+    maintainers = [ "joyanhui" ];
   };
   updateScript = "";
   longName = "Windsurf - Agentic IDE";
