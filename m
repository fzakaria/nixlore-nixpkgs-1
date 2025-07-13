From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gojq: remove aaronjheng from maintainers
Date: Sun, 13 Jul 2025 08:55:38 +0000
Message-ID: <424781.patch.a6c6fe3394a3@nixpkgs.nixlore.dev>
In-Reply-To: <424781@nixpkgs.nixlore.dev>
References: <424781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424781/commits/a6c6fe3394a3bc3ef6bbffdb78ef6a6a218ccc61
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gojq/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/go/gojq/package.nix b/pkgs/by-name/go/gojq/package.nix
index 895730ce9e0a..bc9946df3589 100644
--- a/pkgs/by-name/go/gojq/package.nix
+++ b/pkgs/by-name/go/gojq/package.nix
@@ -47,7 +47,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       xiaoxiangmoe
-      aaronjheng
     ];
     mainProgram = "gojq";
   };
