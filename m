From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] gitbutler-ui: Do not use URI in desktop file
Date: Sun, 18 Feb 2024 05:35:16 +0000
Message-ID: <289664.patch.15a627b4ea87@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/15a627b4ea8780fe04cfc55914b17a9d8183fd8b
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index c8b5f480646d..3b115e2b2ad6 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage rec {
       genericName = "Git client";
       categories = [ "Development" ];
       comment = meta.description;
-      exec = "GitButler %u";
+      exec = "GitButler";
       icon = "gitbutler";
       terminal = false;
       type = "Application";
