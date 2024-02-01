From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] fixup! Implement xppen configuration persistence
Date: Thu, 01 Feb 2024 22:51:58 +0000
Message-ID: <285660.patch.855cde82979e@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/855cde82979e3fa7e8daefeaa6516c5052a24b4c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xppen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index ecf03dd540e3..6e99e940547d 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -18,7 +18,7 @@ buildFHSEnv {
   ];
 
   extraBwrapArgs = [
-    "--ro-bind /var/lib/pentablet /var/lib/pentablet"
+    "--bind /var/lib/pentablet /var/lib/pentablet"
   ];
 
   extraBuildCommands = ''
