From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-q2: 1.7.4 -> 1.7.6
Date: Sun, 23 Mar 2025 20:10:06 +0000
Message-ID: <392498.patch.b5ad68de130e@nixpkgs.nixlore.dev>
In-Reply-To: <392498@nixpkgs.nixlore.dev>
References: <392498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392498/commits/b5ad68de130ea4e401b80d634b9e844259c1c6ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django-q2/django-q2/compare/refs/tags/v1.7.4...v1.7.6

Changelog: https://github.com/django-q2/django-q2/releases/tag/v1.7.6
---
 pkgs/development/python-modules/django-q2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
index fd858f727e53..a3768637324a 100644
--- a/pkgs/development/python-modules/django-q2/default.nix
+++ b/pkgs/development/python-modules/django-q2/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "django-q2";
-  version = "1.7.4";
+  version = "1.7.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-q2";
     repo = "django-q2";
     tag = "v${version}";
-    hash = "sha256-mp/IZkfT64xW42B1TEO6lSHxvLQbeH4td8vqZH7wUxM=";
+    hash = "sha256-L2IrLKszo2UCpeioAwI8c636KwQgNCEJjHUDY2Ctv4A=";
   };
 
   postPatch = ''
