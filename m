From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] isobiscuit: version 0.3.13
Date: Mon, 17 Mar 2025 08:25:40 +0000
Message-ID: <390605.patch.eef30399f14a@nixpkgs.nixlore.dev>
In-Reply-To: <390605@nixpkgs.nixlore.dev>
References: <390605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390605/commits/eef30399f14a988ef61cc069de91ad766555dfd1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix           | 6 ++----
 pkgs/tools/virtualization/isobiscuit/default.nix | 6 ++----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index 58c388a19c5d..870ac7d1342f 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -8,17 +8,15 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.3.4";
+  version = "0.3.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1fi2kxf64igzqayldbpsk1rhs9jz14wp3kwps1swnl3n6my4i1y9";
+    sha256 = "1rhd3gxp8wzvd16hb7yv9p8m842s2vw8s253nx2iqvqrqgm6hbih";
   };
 
   propagatedBuildInputs = with python3Packages; [
     requests
-    grpcio
-    grpcio-tools
     pyyaml
     colorama
     poetry-core
diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index 5ee3dd4d114a..870ac7d1342f 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -8,17 +8,15 @@
 
 buildPythonPackage rec {
   pname = "isobiscuit";
-  version = "0.8.1";
+  version = "0.3.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1mjd2zks63d16hdcpj1dn85p44vx9xd8b4zyalgzbn0nj82223wn";
+    sha256 = "1rhd3gxp8wzvd16hb7yv9p8m842s2vw8s253nx2iqvqrqgm6hbih";
   };
 
   propagatedBuildInputs = with python3Packages; [
     requests
-    grpcio
-    grpcio-tools
     pyyaml
     colorama
     poetry-core
