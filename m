From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.cyclonedx-python-lib: refactor
Date: Tue, 23 Jan 2024 17:53:33 +0000
Message-ID: <283273.patch.b8ea361606a8@nixpkgs.nixlore.dev>
In-Reply-To: <283273@nixpkgs.nixlore.dev>
References: <283273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283273/commits/b8ea361606a8d6455ec9bc75202b1a19dd6e895f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cyclonedx-python-lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 54d60666acee..26fed6a0b493 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -24,7 +24,7 @@
 buildPythonPackage rec {
   pname = "cyclonedx-python-lib";
   version = "6.4.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
