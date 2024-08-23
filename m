From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.types-python-dateutil: refactor
Date: Fri, 23 Aug 2024 07:05:54 +0000
Message-ID: <336710.patch.c43758410175@nixpkgs.nixlore.dev>
In-Reply-To: <336710@nixpkgs.nixlore.dev>
References: <336710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336710/commits/c43758410175247734b55d1a92d94c8c1d1383e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-python-dateutil/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-python-dateutil/default.nix b/pkgs/development/python-modules/types-python-dateutil/default.nix
index e4739be8ac1a..3b93488ca02a 100644
--- a/pkgs/development/python-modules/types-python-dateutil/default.nix
+++ b/pkgs/development/python-modules/types-python-dateutil/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     hash = "sha256-lknR3Lb+8QRvsYvr6eoqoAKLFgkYUYw0WJpGBF9uvZg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  builkd-system = [ setuptools ];
 
   # Modules doesn't have tests
   doCheck = false;
