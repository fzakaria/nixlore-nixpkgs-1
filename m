From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] neatvnc: 0.9.1 -> 0.9.2
Date: Sun, 23 Feb 2025 14:59:56 +0000
Message-ID: <384530.patch.5aeca2ed8b47@nixpkgs.nixlore.dev>
In-Reply-To: <384530@nixpkgs.nixlore.dev>
References: <384530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384530/commits/5aeca2ed8b4708219585f44177846fbbf88fd87e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/any1/neatvnc/compare/v0.9.1...v0.9.2

Changelog: https://github.com/any1/neatvnc/releases/tag/v0.9.2
(cherry picked from commit b48fa32d8ff0ce8f5f985d77e5e5bb06cb393651)
---
 pkgs/by-name/ne/neatvnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neatvnc/package.nix b/pkgs/by-name/ne/neatvnc/package.nix
index 8b55fc61ecf3..343f3a082af1 100644
--- a/pkgs/by-name/ne/neatvnc/package.nix
+++ b/pkgs/by-name/ne/neatvnc/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "neatvnc";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "neatvnc";
     rev = "v${version}";
-    hash = "sha256-po7X3Gnt+mt1ZgJqvqe2fS5ITnKA0v2ZRB5NEjABGP8=";
+    hash = "sha256-9rqlSssf0rH0SkbUGYvK3dTMxISHPsbOY1c9SdnShso=";
   };
 
   strictDeps = true;
