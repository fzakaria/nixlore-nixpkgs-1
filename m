From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.getjump: 2.4.1 -> 2.4.2
Date: Wed, 17 Jan 2024 10:50:54 +0000
Message-ID: <281502.patch.bf7bff0c1887@nixpkgs.nixlore.dev>
In-Reply-To: <281502@nixpkgs.nixlore.dev>
References: <281502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281502/commits/bf7bff0c188789f5224488f40e6186ea5f755462
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eggplants/getjump/compare/v2.4.1...v2.4.2
---
 pkgs/development/python-modules/getjump/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/getjump/default.nix b/pkgs/development/python-modules/getjump/default.nix
index 3decbf7aed2e..d7a46de9038b 100644
--- a/pkgs/development/python-modules/getjump/default.nix
+++ b/pkgs/development/python-modules/getjump/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "getjump";
-  version = "2.4.1";
+  version = "2.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rNMhyUqrliKf6CPhZfyUwN00D4TgOWjPCoqihOB0PDE=";
+    hash = "sha256-WSLfhVCqP+N+2Rs2PUXOknnlNx3UtWdFYrK1lTW1fqQ=";
   };
 
   nativeBuildInputs = [
