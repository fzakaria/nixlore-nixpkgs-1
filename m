From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] isobiscuit: added extract feature
Date: Mon, 17 Mar 2025 13:58:17 +0000
Message-ID: <390678.patch.9a1da85c5884@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/9a1da85c5884f2519dbaf2d23563f8dca1117a20
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index b7f7b6f15555..58c388a19c5d 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.3.3";
+  version = "0.3.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0aliv0iljs9ch38jviilhqcmns8qv3y9mgw7kfd269b00zjw8fxq";
+    sha256 = "1fi2kxf64igzqayldbpsk1rhs9jz14wp3kwps1swnl3n6my4i1y9";
   };
 
   propagatedBuildInputs = with python3Packages; [
