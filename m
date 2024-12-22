From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.cbor2: 5.6.4 -> 5.6.5
Date: Sun, 22 Dec 2024 21:04:15 +0000
Message-ID: <367457.patch.a91c09557a3d@nixpkgs.nixlore.dev>
In-Reply-To: <367457@nixpkgs.nixlore.dev>
References: <367457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367457/commits/a91c09557a3d1abba691c7adf9c2dac908d2455d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cbor2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index 205c91fddaae..07308bc2f45a 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "cbor2";
-  version = "5.6.4";
+  version = "5.6.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HFM8UN3oa+8caVBgIFSg/6PDduiw4gx7j1sQh5P2mD4=";
+    hash = "sha256-toKCBnfuHbukX32hGJjScg+S4Gvjas7CkIZ9Xr89fgk=";
   };
 
   build-system = [
