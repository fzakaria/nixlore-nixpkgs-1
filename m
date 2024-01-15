From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hpx: 1.8.1 -> 1.9.1
Date: Mon, 15 Jan 2024 14:17:41 +0000
Message-ID: <281144.patch.0f567b49308f@nixpkgs.nixlore.dev>
In-Reply-To: <281144@nixpkgs.nixlore.dev>
References: <281144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281144/commits/0f567b49308fcb5f698b7c4914a97acfdd3bebcc
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

released in august 2023
https://hpx-docs.stellar-group.org/tags/v1.9.1/html/releases/whats_new_1_9_1.html

hpx: use hash attribute instead of sha256

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/development/libraries/hpx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
index 2464e95c6b6d..b7cefb19fa41 100644
--- a/pkgs/development/libraries/hpx/default.nix
+++ b/pkgs/development/libraries/hpx/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hpx";
-  version = "1.8.1";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "STEllAR-GROUP";
     repo = "hpx";
-    rev = version;
-    sha256 = "sha256-YJ4wHaPE5E6ngUAYrQB1SkW4IoHW71tUDKKNANVA9Xw=";
+    rev = "v${version}";
+    hash = "sha256-1gLDwgCqv+3+rOSG7a3fFsnjqfKpnPpWnBmrW+z+jWw=";
   };
 
   buildInputs = [ asio boost hwloc gperftools ];
