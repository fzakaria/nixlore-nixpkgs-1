From: "Masrkai" <118424417+Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixed layout
Date: Mon, 09 Sep 2024 04:33:36 +0000
Message-ID: <340675.patch.a0832b2a06f7@nixpkgs.nixlore.dev>
In-Reply-To: <340675@nixpkgs.nixlore.dev>
References: <340675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340675/commits/a0832b2a06f787d4b5eaf8aaff72566a9d1b51b1
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 2e9883ab6ab4..df34621913c7 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -44,10 +44,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "To-do list & time tracker for programmers and other digital workers with Jira, Github, and Gitlab integration";
     homepage = "https://super-productivity.com";
-    downloadPage = "https://github.com/johannesjo/super-productivity/releases";
+    downloadPage = "https://github.com/johannesjo/super-productivity";
     license = licenses.mit;
-    maintainers = with maintainers; [ offline ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = pname;
+    maintainers = with maintainers; [ offline ];
+    mainProgram = "super-productivity";
   };
 }
\ No newline at end of file
