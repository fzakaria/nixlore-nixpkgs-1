From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fixup! python313Packages.asyauth-bad: init at 0.0.20
Date: Sat, 31 May 2025 21:19:14 +0000
Message-ID: <412764.patch.45cd9f28d3cb@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/45cd9f28d3cb1efe2217ca8ce224094e0068e774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyauth-bad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyauth-bad/default.nix b/pkgs/development/python-modules/asyauth-bad/default.nix
index cd435b6780da..dae4904fcf81 100644
--- a/pkgs/development/python-modules/asyauth-bad/default.nix
+++ b/pkgs/development/python-modules/asyauth-bad/default.nix
@@ -4,7 +4,7 @@
   asysocks,
   buildPythonPackage,
   fetchFromGitHub,
-  minikerberos,
+  minikerberos-bad,
   setuptools,
   unicrypto,
 }:
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   dependencies = [
     asn1crypto
     asysocks
-    minikerberos
+    minikerberos-bad
     unicrypto
   ];
 
