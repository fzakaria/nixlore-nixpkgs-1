From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pystac: 1.10.1 -> 1.11.0
Date: Fri, 04 Oct 2024 03:53:45 +0000
Message-ID: <346315.patch.794f7c4082a0@nixpkgs.nixlore.dev>
In-Reply-To: <346315@nixpkgs.nixlore.dev>
References: <346315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346315/commits/794f7c4082a0a519c2c426d65ffd8938eeab067e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystac/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystac/default.nix b/pkgs/development/python-modules/pystac/default.nix
index eb7f653db9de..c97862176e26 100644
--- a/pkgs/development/python-modules/pystac/default.nix
+++ b/pkgs/development/python-modules/pystac/default.nix
@@ -17,15 +17,15 @@
 
 buildPythonPackage rec {
   pname = "pystac";
-  version = "1.10.1";
+  version = "1.11.0";
   pyproject = true;
   disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "stac-utils";
     repo = "pystac";
-    rev = "v${version}";
-    hash = "sha256-zJGDhKRX50Muo1YDEzfwypMLISnYBYKkPvUULYkUf68=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yuAam/sXaGMFp1Kwxd28v3nOV05GC3sUY+gKJ4nLwTs=";
   };
 
   build-system = [ setuptools ];
