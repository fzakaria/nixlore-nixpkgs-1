From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdotool: 0.2.1 -> 0.2.2-pre
Date: Tue, 07 May 2024 02:08:38 +0000
Message-ID: <309707.patch.7bfb828d504e@nixpkgs.nixlore.dev>
In-Reply-To: <309707@nixpkgs.nixlore.dev>
References: <309707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309707/commits/7bfb828d504edbcb408efb7385f7717f9ddd54bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdotool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kd/kdotool/package.nix b/pkgs/by-name/kd/kdotool/package.nix
index f6c8f77cea7c..01f1173d0dc8 100644
--- a/pkgs/by-name/kd/kdotool/package.nix
+++ b/pkgs/by-name/kd/kdotool/package.nix
@@ -6,17 +6,17 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "0.2.1";
+  version = "0.2.2-pre";
   pname = "kdotool";
 
   src = fetchFromGitHub {
     owner = "jinliu";
     repo = "kdotool";
     rev = "v${version}";
-    hash = "sha256-ogdZziNV4b3h9LiEyWFrD/I/I4k8Z5rNFTNjQpWBQtg=";
+    hash = "sha256-qx4bWAFQcoLM/r4aNzmoZdjclw8ccAW8lKLda6ON1aQ=";
   };
 
-  cargoHash = "sha256-pL5vLfNWsZi75mI5K/PYVmgHTPCyIKpQY0YU2CJABN8=";
+  cargoHash = "sha256-8w87h4ZKSMXUh4RRORhUBYDhuuG5GRkwl3Ho/u9PAig=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ dbus ];
