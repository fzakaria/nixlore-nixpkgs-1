From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvkit: 1.1.1 -> 1.3.0
Date: Sat, 20 Jan 2024 13:01:50 +0000
Message-ID: <282330.patch.57d11450d02b@nixpkgs.nixlore.dev>
In-Reply-To: <282330@nixpkgs.nixlore.dev>
References: <282330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282330/commits/57d11450d02bfe2271389a2a82350e05ac72c393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/csvkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
index d559f1204915..6d0b38f86a41 100644
--- a/pkgs/tools/text/csvkit/default.nix
+++ b/pkgs/tools/text/csvkit/default.nix
@@ -12,12 +12,12 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "csvkit";
-  version = "1.1.1";
+  version = "1.3.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vt23t49rIq2+1urVrV3kv7Md0sVfMhGyorO2VSkEkiM=";
+    hash = "sha256-uC5q4tK7QWUXEA7Lro1dhWoN/65CtxIIiBSityAeGvg=";
   };
 
   propagatedBuildInputs = with python.pkgs; [
