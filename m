From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-02-19 -> 0-unstable-2025-03-06
Date: Thu, 06 Mar 2025 06:11:34 +0000
Message-ID: <387504.patch.8bfc64d3fb04@nixpkgs.nixlore.dev>
In-Reply-To: <387504@nixpkgs.nixlore.dev>
References: <387504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387504/commits/8bfc64d3fb047e53786a879440f8ff5b70aa38d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 4193b5647120..a1416a1c9379 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -78,13 +78,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-02-19";
+  version = "0-unstable-2025-03-06";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "9242d5a5b8b72f69acc8f7dd73347219468769f8";
-    hash = "sha256-zZ3z6bkrOJVcLgvhyWpFQAUP2yayipN7JkRnMKqW58A=";
+    rev = "af267a56c4be7011ee2bc03cf13d72eb4de789cd";
+    hash = "sha256-V4Usp0qlEbnyH/2XXrvPmMAO8sYhBE0WIZRqpafdS9U=";
     fetchSubmodules = true;
   };
 
