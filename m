From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynmeagps: 1.2.0 -> 1.2.1
Date: Fri, 11 Dec 2026 22:19:27 +0000
Message-ID: <601058.patch.320510a33f42@nixpkgs.nixlore.dev>
In-Reply-To: <601058@nixpkgs.nixlore.dev>
References: <601058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601058/commits/320510a33f42cf2ad4c0119b716afa1f844ed5fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynmeagps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynmeagps/default.nix b/pkgs/development/python-modules/pynmeagps/default.nix
index efb194134c34..fffa29b4c1fc 100644
--- a/pkgs/development/python-modules/pynmeagps/default.nix
+++ b/pkgs/development/python-modules/pynmeagps/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynmeagps";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "semuconsulting";
     repo = "pynmeagps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XCEuU+ORrKQFkO283A+Q6jUunDXf/RFsCRkWGUW7sRg=";
+    hash = "sha256-y59vDGWvyDT/OdrxoQZqkAwLRKzkPljyW5de6tc+ve8=";
   };
 
   build-system = [ setuptools ];
