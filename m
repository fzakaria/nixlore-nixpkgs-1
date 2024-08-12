From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.labgrid: 23.0.6 -> 24.0
Date: Mon, 12 Aug 2024 14:52:14 +0000
Message-ID: <334158.patch.6fd55442d257@nixpkgs.nixlore.dev>
In-Reply-To: <334158@nixpkgs.nixlore.dev>
References: <334158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334158/commits/6fd55442d257c9b06a3193f30f2c6beca0486197
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labgrid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index b283a72b09ed..57e1a751cd52 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -27,13 +27,13 @@
 
 buildPythonPackage rec {
   pname = "labgrid";
-  version = "23.0.6";
+  version = "24.0";
 
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
     rev = "refs/tags/v${version}";
-    hash = "sha256-UAfBzQZeFNs2UJSFb5fH5wHXQoVU/dOTFciR0/UB7vc=";
+    hash = "sha256-XlndAmLkDjb4S2BD85noTMJCeqa5srZocjgg1x6Ry/g=";
   };
 
   nativeBuildInputs = [
