From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-stubs-ext: 5.1.3 -> 5.2.0
Date: Sat, 10 May 2025 16:32:05 +0000
Message-ID: <405935.patch.cb3f7bdbf8c0@nixpkgs.nixlore.dev>
In-Reply-To: <405935@nixpkgs.nixlore.dev>
References: <405935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405935/commits/cb3f7bdbf8c0d9ed3a79bb2cbbab2b6553be534b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-stubs-ext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-stubs-ext/default.nix b/pkgs/development/python-modules/django-stubs-ext/default.nix
index 02f5769c60d3..40464d29fcff 100644
--- a/pkgs/development/python-modules/django-stubs-ext/default.nix
+++ b/pkgs/development/python-modules/django-stubs-ext/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "django-stubs-ext";
-  version = "5.1.3";
+  version = "5.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchPypi {
     pname = "django_stubs_ext";
     inherit version;
-    hash = "sha256-PmD4Izfw1Ao2LzSb8VU5FEuW5M6029Ajm+HNcfanStA=";
+    hash = "sha256-AMSuMHtTj1ZDr3YakUw/jk4/JfTnxtcJjxkGwNjyqsk=";
   };
 
   build-system = [ setuptools ];
