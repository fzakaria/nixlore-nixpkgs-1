From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python312Packages.django-cors-headers: 4.4.0 -> 4.6.0
Date: Wed, 15 Jan 2025 21:17:17 +0000
Message-ID: <374142.patch.49e22ef4aa50@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/49e22ef4aa5090ba9a7bea50b4fa37ec7196e9fa
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adamchainz/django-cors-headers/compare/4.4.0...4.6.0
---
 .../python-modules/django-cors-headers/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cors-headers/default.nix b/pkgs/development/python-modules/django-cors-headers/default.nix
index 6271f6ade6f4..ab6026814d42 100644
--- a/pkgs/development/python-modules/django-cors-headers/default.nix
+++ b/pkgs/development/python-modules/django-cors-headers/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-cors-headers";
-  version = "4.4.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = pname;
     rev = version;
-    hash = "sha256-/uTQ09zIjRV1Ilb/mXyr4zn5tJI/mNFHpfql2ptuER4=";
+    hash = "sha256-Dvsuj+U1YFC9jT5qkh2h1aL71JkRsAyXW4rxhLzEbOw=";
   };
 
   build-system = [ setuptools ];
