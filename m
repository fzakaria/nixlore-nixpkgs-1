From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore: 2.3.22 -> 2.3.24
Date: Fri, 11 Dec 2026 19:13:58 +0000
Message-ID: <600964.patch.ebe2eb7e9029@nixpkgs.nixlore.dev>
In-Reply-To: <600964@nixpkgs.nixlore.dev>
References: <600964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600964/commits/ebe2eb7e902974121965dedeace9e404814142f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meshcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
index a911175cfec7..fab2c3f73396 100644
--- a/pkgs/development/python-modules/meshcore/default.nix
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meshcore";
-  version = "2.3.22";
+  version = "2.3.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jtnafKh5vJLPN51ygPNKIFioEEL5YLTIJpsBYiyn9Vg=";
+    hash = "sha256-gMVL+tJJ8ZNi1j1WlU12ohosC7D0fQvqINbAw7dFVsU=";
   };
 
   build-system = [ hatchling ];
