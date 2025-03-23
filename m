From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-two-factor-auth: 1.15.5 -> 1.17.0
Date: Sun, 23 Mar 2025 13:16:08 +0000
Message-ID: <392371.patch.fd029d5da7e7@nixpkgs.nixlore.dev>
In-Reply-To: <392371@nixpkgs.nixlore.dev>
References: <392371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392371/commits/fd029d5da7e7df959aaf1d3c6c8bfc0dc0d7a03b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jazzband/django-two-factor-auth/compare/refs/tags/1.15.5...1.17.0

Changelog: https://github.com/jazzband/django-two-factor-auth/releases/tag/1.17.0
---
 .../python-modules/django-two-factor-auth/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-two-factor-auth/default.nix b/pkgs/development/python-modules/django-two-factor-auth/default.nix
index 0f9b2a2ec6ab..7cd848fdd492 100644
--- a/pkgs/development/python-modules/django-two-factor-auth/default.nix
+++ b/pkgs/development/python-modules/django-two-factor-auth/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "django-two-factor-auth";
-  version = "1.15.5";
+  version = "1.17.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "jazzband";
     repo = "django-two-factor-auth";
     tag = version;
-    hash = "sha256-Sr7L3ioeofyADHb1NSgs0GmVbzX7rro7yhhG9Gq6GJE=";
+    hash = "sha256-gg5QpPQbYnQr7KkCXFZ9Gnz48Cf4Nm67uV6JuyxK18c=";
   };
 
   build-system = [ setuptools-scm ];
