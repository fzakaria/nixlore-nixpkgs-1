From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micro: add pbsds to maintainers
Date: Thu, 29 Aug 2024 02:48:19 +0000
Message-ID: <338085.patch.f561cf57987c@nixpkgs.nixlore.dev>
In-Reply-To: <338085@nixpkgs.nixlore.dev>
References: <338085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338085/commits/f561cf57987c0337a32ee6d6bac6e6fa09edeed0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index 04755a16aaf9..e7c25d77bc40 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -93,6 +93,7 @@ let
 
     meta = {
       homepage = "https://micro-editor.github.io";
+      changelog = "https://github.com/zyedidia/micro/releases/";
       description = "Modern and intuitive terminal-based text editor";
       longDescription = ''
         micro is a terminal-based text editor that aims to be easy to use and
@@ -106,7 +107,10 @@ let
       '';
       license = lib.licenses.mit;
       mainProgram = "micro";
-      maintainers = with lib.maintainers; [ AndersonTorres ];
+      maintainers = with lib.maintainers; [
+        AndersonTorres
+        pbsds
+      ];
     };
   };
 in
