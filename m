From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-gvm: fix build
Date: Fri, 25 Oct 2024 00:38:59 +0000
Message-ID: <351055.patch.75e6c09a6deb@nixpkgs.nixlore.dev>
In-Reply-To: <351055@nixpkgs.nixlore.dev>
References: <351055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351055/commits/75e6c09a6debe58204d5b2ebcd1e22a2c3500f9c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index 6d346d6c638b..41a851a2abdf 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -7,6 +7,7 @@
   lxml,
   paramiko,
   poetry-core,
+  pynacl,
   pontos,
   pytestCheckHook,
   pythonOlder,
@@ -36,6 +37,7 @@ buildPythonPackage rec {
     lxml
     paramiko
     typing-extensions
+    pynacl
   ];
 
   nativeCheckInputs = [
