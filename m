From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.openant: 1.3.1 -> 1.3.3
Date: Wed, 26 Mar 2025 07:42:23 +0000
Message-ID: <393318.patch.b5b48baa8a7f@nixpkgs.nixlore.dev>
In-Reply-To: <393318@nixpkgs.nixlore.dev>
References: <393318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393318/commits/b5b48baa8a7fbbc26ce0d4c94ae6faa3f693abdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openant/default.nix b/pkgs/development/python-modules/openant/default.nix
index c97bee218322..eee03a8b192e 100644
--- a/pkgs/development/python-modules/openant/default.nix
+++ b/pkgs/development/python-modules/openant/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "openant-unstable";
-  version = "1.3.1";
+  version = "1.3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Tigge";
     repo = "openant";
     tag = "v${version}";
-    hash = "sha256-wDtHlkVyD7mMDXZ4LGMgatr9sSlQKVbgkYsKvHGr9Pc=";
+    hash = "sha256-XUPL2BJQnQNUX105d342TLiGI28kc+iZ6oRofO0VLjk=";
   };
 
   nativeBuildInputs = [ setuptools ];
