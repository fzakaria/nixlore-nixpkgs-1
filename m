From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] gitbutler-ui, gitbutler: Allow redistribution
Date: Sun, 18 Feb 2024 05:35:20 +0000
Message-ID: <289664.patch.b66babc83fee@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/b66babc83fee633a94eb4ef41ca3c222da3b137f
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is permitted according to the license.
---
 pkgs/by-name/gi/gitbutler-ui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
index 08d265cf1c27..75d38ea1efd1 100644
--- a/pkgs/by-name/gi/gitbutler-ui/package.nix
+++ b/pkgs/by-name/gi/gitbutler-ui/package.nix
@@ -62,6 +62,7 @@ mkYarnPackage rec {
       fullName = "Functional Source License, Version 1.0, MIT Change License";
       url = "https://github.com/gitbutlerapp/gitbutler/blob/master/LICENSE.md";
       free = false;
+      redistributable = true;
     };
     maintainers = with lib.maintainers; [ hacker1024 ];
     platforms = with lib.platforms; all;
