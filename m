From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ansible-compat: remove unneeded git from nativeCheckInputs
Date: Tue, 31 Dec 2024 14:31:20 +0000
Message-ID: <369688.patch.bc269b93b00e@nixpkgs.nixlore.dev>
In-Reply-To: <369688@nixpkgs.nixlore.dev>
References: <369688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369688/commits/bc269b93b00e6c576da545bbfca431c37afd9401
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index b31b55082467..16e9924ef09f 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -15,7 +15,6 @@
   coreutils,
   ansible-core,
   flaky,
-  git,
   pytest-mock,
   pytestCheckHook,
 }:
@@ -51,7 +50,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     ansible-core
     flaky
-    git
     pytest-mock
     pytestCheckHook
   ];
