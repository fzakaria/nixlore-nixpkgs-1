From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.functiontrace: 0.3.7 -> 0.3.10
Date: Fri, 11 Apr 2025 19:14:49 +0000
Message-ID: <397992.patch.4de45e106eb3@nixpkgs.nixlore.dev>
In-Reply-To: <397992@nixpkgs.nixlore.dev>
References: <397992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397992/commits/4de45e106eb3e6de2334fcead1fe548b65e58e3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/functiontrace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
index 0982baa619e2..505c5f14d9e8 100644
--- a/pkgs/development/python-modules/functiontrace/default.nix
+++ b/pkgs/development/python-modules/functiontrace/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "functiontrace";
-  version = "0.3.7";
+  version = "0.3.10";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3bnxZFq1/D9ntwfv7O2YU6MnKEDWWIG4zX0e3cgCleg=";
+    hash = "sha256-E2MNp3wKb9FEjEQK/vL/XBfScPuAwbWV5JeA9+ujckY=";
   };
 
   nativeBuildInputs = [
