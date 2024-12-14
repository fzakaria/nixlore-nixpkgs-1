From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yo: 5.0.0 -> 5.1.0
Date: Sat, 14 Dec 2024 03:54:37 +0000
Message-ID: <365098.patch.eaac8c831067@nixpkgs.nixlore.dev>
In-Reply-To: <365098@nixpkgs.nixlore.dev>
References: <365098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365098/commits/eaac8c8310675b162f8d52239351085dd2b8f574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
index 58b48ff2b939..f76ed3dc12bf 100644
--- a/pkgs/by-name/yo/yo/package.nix
+++ b/pkgs/by-name/yo/yo/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "yo";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "yeoman";
     repo = "yo";
     rev = "v${version}";
-    hash = "sha256-0UkDANW58OZcEXGAgZ0Omob2AWyO6WszbN1nHLavdsM=";
+    hash = "sha256-twV5vmQ5loR8j9guf0w5DG4sU4BQYz22GjqjsUkqE4U=";
   };
 
-  npmDepsHash = "sha256-z0ZYrIk7FJXBsZJ72LiBWXJMI7FrCP/EjSTgqis+zIs=";
+  npmDepsHash = "sha256-QmJDtI2PR829owY0c7DjjIwm7+TK3M/YojD0kAv1ETY=";
 
   dontNpmBuild = true;
 
