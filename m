From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolve-core: 1.6 -> 1.7
Date: Fri, 14 Feb 2025 13:13:01 +0000
Message-ID: <382041.patch.ab58e267e35e@nixpkgs.nixlore.dev>
In-Reply-To: <382041@nixpkgs.nixlore.dev>
References: <382041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382041/commits/ab58e267e35e3653777722e05bbcd3fbef5b870f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evolve-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evolve-core/package.nix b/pkgs/by-name/ev/evolve-core/package.nix
index f9da5c20318c..6f6d0e8c0e03 100644
--- a/pkgs/by-name/ev/evolve-core/package.nix
+++ b/pkgs/by-name/ev/evolve-core/package.nix
@@ -9,13 +9,13 @@
 
 flutter327.buildFlutterApplication rec {
   pname = "evolve-core";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner = "arcnations-united";
     repo = "evolve-core";
     tag = "v${version}";
-    hash = "sha256-W8KpGQ81wjv/tAl09ax/a4Any5PNhhl1DIABhWgAwdc=";
+    hash = "sha256-U5qMJ3aquD2EzWXwTKw0GJPdaCmK68v8DLdJMAwKrzs=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
