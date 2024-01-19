From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrop: 0.3.0 -> 0.4.3
Date: Fri, 19 Jan 2024 09:19:22 +0000
Message-ID: <282011.patch.23b33e0ebe31@nixpkgs.nixlore.dev>
In-Reply-To: <282011@nixpkgs.nixlore.dev>
References: <282011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282011/commits/23b33e0ebe3135cfbd2c2cc04cd4f7ea811f4f5b
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
index a16d7ac6af9d..abb449623a3d 100755
--- a/pkgs/by-name/hd/hdrop/package.nix
+++ b/pkgs/by-name/hd/hdrop/package.nix
@@ -13,13 +13,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "hdrop";
-  version = "0.3.0";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "Schweber";
     repo = "hdrop";
     rev = "v${version}";
-    hash = "sha256-IVLc1USBkkIBEll1jRIAAszyGCmpw5Sy74Zyalv3W+w=";
+    hash = "sha256-PEudCScSCg01ny8ZIe6mOhY+MuMfh3OehW3ZT8G59cI=";
   };
 
   nativeBuildInputs = [
