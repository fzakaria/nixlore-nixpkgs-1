From: "error" <github@undefinedbehavior.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifpal: 0.27.0 -> 0.27.4
Date: Mon, 18 Nov 2024 13:39:19 +0000
Message-ID: <356957.patch.8dd8ed68a168@nixpkgs.nixlore.dev>
In-Reply-To: <356957@nixpkgs.nixlore.dev>
References: <356957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356957/commits/8dd8ed68a1685a373361cc87a41beb1837b4d297
X-GitHub-Login: Error-undef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifpal/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
index 378bd4731a41..41172aab28bb 100644
--- a/pkgs/by-name/ve/verifpal/package.nix
+++ b/pkgs/by-name/ve/verifpal/package.nix
@@ -1,20 +1,21 @@
 { lib
-, fetchgit
+, fetchFromGitHub
 , buildGoModule
 , pigeon
 }:
 
 buildGoModule rec {
   pname = "verifpal";
-  version = "0.27.0";
+  version = "0.27.4";
 
-  src = fetchgit {
-    url = "https://source.symbolic.software/verifpal/verifpal.git";
+  src = fetchFromGitHub {
+    owner = "symbolicsoft";
+    repo = "verifpal";
     rev = "v${version}";
-    hash = "sha256-rihY5p6nJ1PKjI+gn3NNXy+uzeBG2UNyRYy3UjScf2Q=";
+    hash = "sha256-kBeQ7U97Ezj85A/FbNnE1dXR7VJzx0EUrDbzwOgKl8E=";
   };
 
-  vendorHash = "sha256-XOCRwh2nEIC+GjGwqd7nhGWQD7vBMLEZZ2FNxs0NX+E=";
+  vendorHash = "sha256-FvboLGdT+/W5on7NSzRp9QfV2peNVICypSFWAGFakLU=";
 
   nativeBuildInputs = [ pigeon ];
 
