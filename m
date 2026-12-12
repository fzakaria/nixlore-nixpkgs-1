From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-security: 5.8.2 -> 5.8.5
Date: Sat, 12 Dec 2026 09:38:55 +0000
Message-ID: <601218.patch.9b41213c1650@nixpkgs.nixlore.dev>
In-Reply-To: <601218@nixpkgs.nixlore.dev>
References: <601218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601218/commits/9b41213c1650aad1094c3a80f0ecdd561390a0ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.9.x introduce breaking changes
this release fixes the following security bugs:

GHSA-9cff-vx96-fwpv
GHSA-xmfm-chhh-ch9j
GHSA-ccgp-pv8r-95wm

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit a0d2d365f86a1d7a6e88a3e34efa877202644057)
---
 pkgs/development/python-modules/flask-security/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 70f7f543996c..e3100a09742f 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -51,14 +51,14 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.8.2";
+  version = "5.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-WRhQqSSlPKqY/NxqPCG3izYy782vCq6JGRzReL8Qwqw=";
+    hash = "sha256-kKYsg1dmIgIOJ3b78x+8wzXsqKqsYg18rM9jcO8mt6w=";
   };
 
   build-system = [ flit-core ];
