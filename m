From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smtp4dev: add defelo as maintainer
Date: Fri, 30 May 2025 05:22:40 +0000
Message-ID: <412250.patch.8e1a7a58a245@nixpkgs.nixlore.dev>
In-Reply-To: <412250@nixpkgs.nixlore.dev>
References: <412250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412250/commits/8e1a7a58a245d92d262bccc3eb48171baf7d1736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44b108efca5e7f7daa855ce7c92f8e97a9732590)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 9bf28dcf869e..7a4abeaa4a71 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -57,6 +57,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       rucadi
       jchw
+      defelo
     ];
     platforms = lib.platforms.unix;
   };
