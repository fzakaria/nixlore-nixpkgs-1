From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.toml-adapt: 0.3.3 -> 0.3.4
Date: Wed, 12 Feb 2025 05:59:14 +0000
Message-ID: <381366.patch.c4a4b01937f8@nixpkgs.nixlore.dev>
In-Reply-To: <381366@nixpkgs.nixlore.dev>
References: <381366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381366/commits/c4a4b01937f8e456e6563eea27e1158bd3420b24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toml-adapt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/toml-adapt/default.nix b/pkgs/development/python-modules/toml-adapt/default.nix
index 7fa28d92e00b..498295b1e4dc 100644
--- a/pkgs/development/python-modules/toml-adapt/default.nix
+++ b/pkgs/development/python-modules/toml-adapt/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "toml-adapt";
-  version = "0.3.3";
+  version = "0.3.4";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "firefly-cpp";
     repo = "toml-adapt";
     tag = version;
-    hash = "sha256-KD5dTr/wxFbDg3AbfE0jUbgNjvxqDmbHwjY5Dmp6JFI=";
+    hash = "sha256-GtwE8P4uP3F6wOrzv/vZ4CJR4tzF7CxpWV/8X/hBZhc=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Simple Command-line interface for manipulating toml files";
     homepage = "https://github.com/firefly-cpp/toml-adapt";
-    changelog = "https://github.com/firefly-cpp/toml-adapt/releases/tag/${version}";
+    changelog = "https://github.com/firefly-cpp/toml-adapt/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ firefly-cpp ];
     mainProgram = "toml-adapt";
