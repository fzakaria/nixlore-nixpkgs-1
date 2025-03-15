From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treefmt: add @MattSturgeon to maintainers
Date: Sat, 15 Mar 2025 14:37:55 +0000
Message-ID: <390147.patch.cc720d106fea@nixpkgs.nixlore.dev>
In-Reply-To: <390147@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147/commits/cc720d106fea571e53ecc1fdbe212eb67001010b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
index 0aca91e20c5c..32400a505452 100644
--- a/pkgs/by-name/tr/treefmt/package.nix
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -31,9 +31,10 @@ buildGoModule rec {
     description = "one CLI to format the code tree";
     homepage = "https://github.com/numtide/treefmt";
     license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.brianmcgee
-      lib.maintainers.zimbatm
+    maintainers = with lib.maintainers; [
+      brianmcgee
+      MattSturgeon
+      zimbatm
     ];
     mainProgram = "treefmt";
   };
