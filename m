From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.unicodedata2: 15.1.0 -> 16.0.0
Date: Thu, 16 Jan 2025 10:15:55 +0000
Message-ID: <374271.patch.36b434d90ac5@nixpkgs.nixlore.dev>
In-Reply-To: <374271@nixpkgs.nixlore.dev>
References: <374271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374271/commits/36b434d90ac5bbf29bb03b99d178844f3abc2c15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unicodedata2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicodedata2/default.nix b/pkgs/development/python-modules/unicodedata2/default.nix
index 4857edc8d73e..4f632ebec3e4 100644
--- a/pkgs/development/python-modules/unicodedata2/default.nix
+++ b/pkgs/development/python-modules/unicodedata2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "unicodedata2";
-  version = "15.1.0";
+  version = "16.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-yzDxia1mSC+FKaRdpxsqiEHpvSuzdswpMwA6SlWgdkg=";
+    hash = "sha256-BUiNZZK1nNeLYew304clQWst9i76+moNY6YxsnqkdPw=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
