From: "joyanhui" <joyanhui@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] modify the windsurf maintainer information again
Date: Sat, 08 Feb 2025 07:17:58 +0000
Message-ID: <380286.patch.79ff08d3d37f@nixpkgs.nixlore.dev>
In-Reply-To: <380286@nixpkgs.nixlore.dev>
References: <380286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380286/commits/79ff08d3d37ff6f7e0e8095ddd7f17d02323b34d
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-windsurf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-windsurf/package.nix b/pkgs/by-name/co/code-windsurf/package.nix
index 72bead633985..522ffe790976 100644
--- a/pkgs/by-name/co/code-windsurf/package.nix
+++ b/pkgs/by-name/co/code-windsurf/package.nix
@@ -30,7 +30,7 @@ callPackage (pkgs.path + "/pkgs/applications/editors/vscode/generic.nix") {
       "x86_64-linux"
     ];
     mainProgram = "windsurf";
-    maintainers = [ "joyanhui" ];
+    maintainers = [ joyanhui ];
   };
   updateScript = "";
   longName = "Windsurf - Agentic IDE";
