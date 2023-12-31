From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.types-requests: 2.31.0.10 -> 2.31.0.20231231
Date: Sun, 31 Dec 2023 07:20:47 +0000
Message-ID: <277853.patch.39815170c662@nixpkgs.nixlore.dev>
In-Reply-To: <277853@nixpkgs.nixlore.dev>
References: <277853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277853/commits/39815170c662f0a4415842ef2cb378dae362c89a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-requests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-requests/default.nix b/pkgs/development/python-modules/types-requests/default.nix
index 557dce437d2a..82e9dcfe0e05 100644
--- a/pkgs/development/python-modules/types-requests/default.nix
+++ b/pkgs/development/python-modules/types-requests/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "types-requests";
-  version = "2.31.0.10";
+  version = "2.31.0.20231231";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3FhSp28er2Dq+oGi5Qrvo9HwFcNM8MuhMJMIZrGyKpI=";
+    hash = "sha256-D4wMl2R3M4QSKBNUjZ7qkqXE4fM+1UVWtQiWjsUGXO4=";
   };
 
   propagatedBuildInputs = [
