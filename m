From: "Tim Shilov" <tim@shilov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskwarrior3: 3.1.0 -> 3.2.0
Date: Fri, 15 Nov 2024 15:36:42 +0000
Message-ID: <356198.patch.e84cdd87db1b@nixpkgs.nixlore.dev>
In-Reply-To: <356198@nixpkgs.nixlore.dev>
References: <356198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356198/commits/e84cdd87db1ba23a5f2032e45f601b73c1b1a4f8
X-GitHub-Login: TimShilov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: updated cargo hash
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 4be5fdd072c4..7d1364bcd0c0 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -16,12 +16,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "taskwarrior";
-  version = "3.1.0";
+  version = "3.2.0";
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "taskwarrior";
     rev = "v${version}";
-    hash = "sha256-iKpOExj1xM9rU/rIcOLLKMrZrAfz7y9X2kt2CjfMOOQ=";
+    hash = "sha256-zLD7B6Wtk/HcJO9VE/k96FVnnjHAFE9ZOoeSCp7EucE=";
     fetchSubmodules = true;
   };
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     name = "${pname}-${version}-cargo-deps";
     inherit src;
     sourceRoot = src.name;
-    hash = "sha256-L+hYYKXSOG4XYdexLMG3wdA7st+A9Wk9muzipSNjxrA=";
+    hash = "sha256-sWhoT5iQHMtextJ+lZP6BroAbGYTAtm+YxXjTmyfKXw=";
   };
   cargoRoot = "./";
   preConfigure = ''
