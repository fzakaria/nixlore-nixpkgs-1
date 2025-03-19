From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nimble: add changelog
Date: Wed, 19 Mar 2025 18:19:48 +0000
Message-ID: <391348.patch.c6311dd5d78e@nixpkgs.nixlore.dev>
In-Reply-To: <391348@nixpkgs.nixlore.dev>
References: <391348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391348/commits/c6311dd5d78ee1bbd3d195fa6ebb1967e6627b82
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 55883d1bcb1b..b495f71d01cf 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -39,6 +39,7 @@ buildNimPackage (
     meta = {
       description = "Package manager for the Nim programming language";
       homepage = "https://github.com/nim-lang/nimble";
+      changelog = "https://github.com/nim-lang/nimble/releases/tag/v${final.version}";
       license = lib.licenses.bsd3;
       mainProgram = "nimble";
       maintainers = [ lib.maintainers.daylinmorgan ];
