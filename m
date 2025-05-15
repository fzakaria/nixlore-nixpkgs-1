From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] git-absorb: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 13:31:34 +0000
Message-ID: <407356.patch.7c859e433c84@nixpkgs.nixlore.dev>
In-Reply-To: <407356@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356/commits/7c859e433c849178574d90795f6f629c10ed700d
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-absorb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index 344a043c28c3..4cbe68946f74 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -52,7 +52,6 @@ rustPlatform.buildRustPackage rec {
     description = "git commit --fixup, but automatic";
     license = [ licenses.bsd3 ];
     maintainers = with maintainers; [
-      tomfitzhenry
       matthiasbeyer
     ];
     mainProgram = "git-absorb";
