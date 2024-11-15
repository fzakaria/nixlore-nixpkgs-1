From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] fbthrift: add emily to maintainers
Date: Fri, 15 Nov 2024 16:39:09 +0000
Message-ID: <356219.patch.0293bf6af5f7@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/0293bf6af5f73272e792a07484a25453b0a7c68c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbthrift/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index c8e3360efcbd..46373343695a 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pierreis
       kylesferrazza
+      emily
     ];
   };
 })
