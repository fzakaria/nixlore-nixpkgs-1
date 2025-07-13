From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xh: remove aaronjheng from maintainers
Date: Sun, 13 Jul 2025 08:45:26 +0000
Message-ID: <424778.patch.cc52a08c42fa@nixpkgs.nixlore.dev>
In-Reply-To: <424778@nixpkgs.nixlore.dev>
References: <424778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424778/commits/cc52a08c42fa450a6b38458a772ff68607d04e08
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 74fcbc2f8399..2d1eeec6210d 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -73,7 +73,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       figsoda
-      aaronjheng
       defelo
     ];
     mainProgram = "xh";
