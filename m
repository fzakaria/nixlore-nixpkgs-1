From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python312Packages.django: 4.2.14 -> 4.2.15
Date: Tue, 13 Aug 2024 15:21:56 +0000
Message-ID: <334412.patch.5e12a4df29d6@nixpkgs.nixlore.dev>
In-Reply-To: <334412@nixpkgs.nixlore.dev>
References: <334412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334412/commits/5e12a4df29d652aafd3df1e76aa1e9a0fa20eea0
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/4.2/releases/4.2.15/
https://www.djangoproject.com/weblog/2024/aug/06/security-releases/

Fixes: CVE-2024-41989, CVE-2024-41990, CVE-2024-41991, CVE-2024-42005
---
 pkgs/development/python-modules/django/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index 34f2075a442a..398e0516b7d4 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -44,7 +44,7 @@
 
 buildPythonPackage rec {
   pname = "django";
-  version = "4.2.14";
+  version = "4.2.15";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = "django";
     rev = "refs/tags/${version}";
-    hash = "sha256-Nt+dVIikfe7gJY6/qJzkolkXeSFNBCbCEMSaKYmvCz4=";
+    hash = "sha256-SWENMUsTgP3X3EvFiTgpKCZO0/KaZ1x1stSyp2kM/P4=";
   };
 
   patches =
