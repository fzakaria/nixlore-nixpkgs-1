From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsurf: add sarahec as maintainer
Date: Wed, 19 Mar 2025 20:58:58 +0000
Message-ID: <391378.patch.740499077bf6@nixpkgs.nixlore.dev>
In-Reply-To: <391378@nixpkgs.nixlore.dev>
References: <391378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391378/commits/740499077bf61af4296dc2886223db45912c2e4b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsurf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/windsurf/package.nix b/pkgs/by-name/wi/windsurf/package.nix
index 3e4d6f4f1dc5..c2138ae24d31 100644
--- a/pkgs/by-name/wi/windsurf/package.nix
+++ b/pkgs/by-name/wi/windsurf/package.nix
@@ -47,6 +47,7 @@ callPackage vscode-generic {
     homepage = "https://codeium.com/windsurf";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      sarahec
       xiaoxiangmoe
     ];
     platforms = [
