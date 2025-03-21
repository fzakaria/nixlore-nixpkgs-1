From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plotext: 5.2.8 -> 5.3.2
Date: Fri, 21 Mar 2025 16:39:36 +0000
Message-ID: <391896.patch.2b2b22886c3d@nixpkgs.nixlore.dev>
In-Reply-To: <391896@nixpkgs.nixlore.dev>
References: <391896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391896/commits/2b2b22886c3d4dcac3b6b7224a7aad6883090baa
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plotext/default.nix b/pkgs/development/python-modules/plotext/default.nix
index 614a09e78bed..a7bd0e2e7568 100644
--- a/pkgs/development/python-modules/plotext/default.nix
+++ b/pkgs/development/python-modules/plotext/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "plotext";
-  version = "5.2.8";
+  version = "5.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "piccolomo";
     repo = pname;
     tag = version;
-    hash = "sha256-V7N7p5RxLKYLmJeojikYJ/tT/IpVGzG3ZPVvUisDAVs=";
+    hash = "sha256-4cuStXnZFTlOoBp9w+LrTZavCWEaQdZMY4apGNKvBXE=";
   };
 
   # Package does not have a conventional test suite that can be run with either
