From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-jsonnet: remove aaronjheng from maintainers
Date: Mon, 14 Jul 2025 00:33:59 +0000
Message-ID: <424962.patch.b0e8a55ed3c6@nixpkgs.nixlore.dev>
In-Reply-To: <424962@nixpkgs.nixlore.dev>
References: <424962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424962/commits/b0e8a55ed3c6f812284e0b8fa3ec45b03862b371
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-jsonnet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/go/go-jsonnet/package.nix b/pkgs/by-name/go/go-jsonnet/package.nix
index a932b1531d97..86d3cbf00944 100644
--- a/pkgs/by-name/go/go-jsonnet/package.nix
+++ b/pkgs/by-name/go/go-jsonnet/package.nix
@@ -36,7 +36,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       nshalman
-      aaronjheng
     ];
     mainProgram = "jsonnet";
   };
