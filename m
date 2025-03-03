From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] neatvnc: 0.9.0 -> 0.9.1
Date: Mon, 03 Mar 2025 09:18:29 +0000
Message-ID: <386652.patch.912aa3e19bd6@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/912aa3e19bd6c9b2cf6077c320f8f0726dac2cbe
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/neatvnc/compare/v0.9.0...v0.9.1

Changelog: https://github.com/any1/neatvnc/releases/tag/v0.9.1
(cherry picked from commit de542a4228008dcfee76366223b7cfe84a52ae5e)
---
 pkgs/by-name/ne/neatvnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index d6361474fb66..8b55fc61ecf3 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "neatvnc";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "neatvnc";
     rev = "v${version}";
-    hash = "sha256-O4o225zufEpd+uu5IVGn7Iq+DyUUqd4obAw2h7tEpkI=";
+    hash = "sha256-po7X3Gnt+mt1ZgJqvqe2fS5ITnKA0v2ZRB5NEjABGP8=";
   };
 
   strictDeps = true;
