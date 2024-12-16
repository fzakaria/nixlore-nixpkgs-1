From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bitsandbytes: 0.44.1 -> 0.45.0
Date: Mon, 16 Dec 2024 14:24:42 +0000
Message-ID: <365616.patch.8758992d5e23@nixpkgs.nixlore.dev>
In-Reply-To: <365616@nixpkgs.nixlore.dev>
References: <365616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365616/commits/8758992d5e231709b4a9e54f24c68090172f7d40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitsandbytes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 90dde389144e..ae462c019f07 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -11,7 +11,7 @@
 
 let
   pname = "bitsandbytes";
-  version = "0.44.1";
+  version = "0.45.0";
 
   inherit (torch) cudaPackages cudaSupport;
   inherit (cudaPackages) cudaVersion;
@@ -56,8 +56,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "TimDettmers";
     repo = "bitsandbytes";
-    rev = "refs/tags/${version}";
-    hash = "sha256-yvxD5ymMK5p4Xg7Csx/90mPV3yxUC6QUuF/8BKO2p0k=";
+    tag = version;
+    hash = "sha256-HoZNEDhCPgGwFgwT4NqkbUAy0bYqvki75FBZn5aLuKM=";
   };
 
   # By default, which library is loaded depends on the result of `torch.cuda.is_available()`.
