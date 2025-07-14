From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dust: remove aaronjheng from maintainers
Date: Mon, 14 Jul 2025 00:33:58 +0000
Message-ID: <424962.patch.99dc34dc5310@nixpkgs.nixlore.dev>
In-Reply-To: <424962@nixpkgs.nixlore.dev>
References: <424962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424962/commits/99dc34dc531010293bb2830af2e1341eae6240b3
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dust/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index 9ec638ec6c1f..98e36fb990e6 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -60,7 +60,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/bootandy/dust/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      aaronjheng
       defelo
     ];
     mainProgram = "dust";
