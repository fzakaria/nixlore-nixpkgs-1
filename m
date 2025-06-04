From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scheduler: 0.8.5 -> 0.8.8
Date: Wed, 04 Jun 2025 06:28:46 +0000
Message-ID: <413812.patch.28fc5f748f28@nixpkgs.nixlore.dev>
In-Reply-To: <413812@nixpkgs.nixlore.dev>
References: <413812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413812/commits/28fc5f748f284fc0624342aadcb6a6afde5aa2a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scheduler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scheduler/default.nix b/pkgs/development/python-modules/scheduler/default.nix
index 9a4c6f6d36ae..1b6dfc89bfff 100644
--- a/pkgs/development/python-modules/scheduler/default.nix
+++ b/pkgs/development/python-modules/scheduler/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "scheduler";
-  version = "0.8.5";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8t1AUbD6cpETSoqoY88bSZmj7FuaF6c+7kJDJX2Lp4k=";
+    hash = "sha256-RXWhLNJp5OSJZAmDb9kRVgy2P7djQ2DuYqovpOxJX/0=";
   };
 
   nativeBuildInputs = [
