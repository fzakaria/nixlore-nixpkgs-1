From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xh: add defelo as maintainer
Date: Thu, 22 May 2025 21:48:08 +0000
Message-ID: <409911.patch.73f10046fc13@nixpkgs.nixlore.dev>
In-Reply-To: <409911@nixpkgs.nixlore.dev>
References: <409911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409911/commits/73f10046fc138a35e0ea031e882d0715c2cb82a5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 69b4ee8cb381..74fcbc2f8399 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -74,6 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       figsoda
       aaronjheng
+      defelo
     ];
     mainProgram = "xh";
   };
