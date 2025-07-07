From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.equinox: 0.12.2 -> 0.13.0
Date: Mon, 07 Jul 2025 22:28:15 +0000
Message-ID: <423324.patch.2e268a09b1e5@nixpkgs.nixlore.dev>
In-Reply-To: <423324@nixpkgs.nixlore.dev>
References: <423324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423324/commits/2e268a09b1e5ea5385c261eaae2d8d8b5c9a0568
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/patrick-kidger/equinox/compare/refs/tags/v0.12.2...refs/tags/v0.13.0

Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.13.0
---
 pkgs/development/python-modules/equinox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 36e60ec88570..67b924287e3d 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "equinox";
-  version = "0.12.2";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "equinox";
     tag = "v${version}";
-    hash = "sha256-q/5gNXA8TnHwtm+krVBulHH3QMj9E2JVQgXJk6QYjUI=";
+    hash = "sha256-zXgAuFGWKHShKodi9swnWIry4VU9s4pBhBRoK5KzaL0=";
   };
 
   # Relax speed constraints on tests that can fail on busy builders
