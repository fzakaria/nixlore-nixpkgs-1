From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-jpls: fix pypaBuildFlags
Date: Tue, 29 Oct 2024 07:15:47 +0000
Message-ID: <352042.patch.e3510c096c43@nixpkgs.nixlore.dev>
In-Reply-To: <352042@nixpkgs.nixlore.dev>
References: <352042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352042/commits/e3510c096c43c35b55f1ab791dd935c26ef2576a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow-jpls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pillow-jpls/default.nix b/pkgs/development/python-modules/pillow-jpls/default.nix
index 7aebaf432c00..a55d6d6740e6 100644
--- a/pkgs/development/python-modules/pillow-jpls/default.nix
+++ b/pkgs/development/python-modules/pillow-jpls/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
 
   pypaBuildFlags = [
     "-C"
-    "cmake.args='--preset=sysdeps'"
+    "cmake.args=--preset=sysdeps"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
