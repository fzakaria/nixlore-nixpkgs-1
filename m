From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treefmt: fix whitespace error in `withConfig` docs
Date: Tue, 13 May 2025 06:53:42 +0000
Message-ID: <406685.patch.19852aacbcc2@nixpkgs.nixlore.dev>
In-Reply-To: <406685@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685/commits/19852aacbcc24d7291517276450dd42329ec4607
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treefmt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
index 1210546d1332..a53ec2dab15a 100644
--- a/pkgs/by-name/tr/treefmt/package.nix
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   passthru = {
     /**
-      Wrap treefmt, configured  using structured settings.
+      Wrap treefmt, configured using structured settings.
 
       # Type
 
