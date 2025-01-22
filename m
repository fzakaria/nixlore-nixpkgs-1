From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rundeck: add mainProgram
Date: Wed, 22 Jan 2025 13:12:18 +0000
Message-ID: <375827.patch.a4e9fb56ad4e@nixpkgs.nixlore.dev>
In-Reply-To: <375827@nixpkgs.nixlore.dev>
References: <375827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375827/commits/a4e9fb56ad4ef38b3c882a308ee9ed065e564249
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rundeck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index d1dc4e16a62e..00b6e3bdc93e 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -74,5 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.liberodark ];
+    mainProgram = "rundeck";
   };
 })
