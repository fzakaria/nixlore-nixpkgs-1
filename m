From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-cachalot: 2.6.2 -> 2.6.3
Date: Mon, 12 Aug 2024 14:35:04 +0000
Message-ID: <334152.patch.c76220c6740a@nixpkgs.nixlore.dev>
In-Reply-To: <334152@nixpkgs.nixlore.dev>
References: <334152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334152/commits/c76220c6740a5c4d70cf7e0d7fb2c97282274feb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cachalot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
index 9632291b2a10..95772d937b6c 100644
--- a/pkgs/development/python-modules/django-cachalot/default.nix
+++ b/pkgs/development/python-modules/django-cachalot/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-cachalot";
-  version = "2.6.2";
+  version = "2.6.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "noripyt";
     repo = "django-cachalot";
     rev = "refs/tags/v${version}";
-    hash = "sha256-8sC0uvfnGh3rp6C9/GsEevVDxAiI6MafIBfUuvnPeas=";
+    hash = "sha256-q4w2goxdDqivGVZCRDGOvYARbzmx6P8Gnw9YlYn9Few=";
   };
 
   patches = [
