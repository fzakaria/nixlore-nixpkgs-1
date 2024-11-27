From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mss: 9.0.2 -> 10.0.0
Date: Wed, 27 Nov 2024 18:33:06 +0000
Message-ID: <359644.patch.e59fa966875d@nixpkgs.nixlore.dev>
In-Reply-To: <359644@nixpkgs.nixlore.dev>
References: <359644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359644/commits/e59fa966875d8228c4689a7774467cce276cf335
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index a967c90bd858..f7b5a590b1ba 100644
--- a/pkgs/development/python-modules/mss/default.nix
+++ b/pkgs/development/python-modules/mss/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "mss";
-  version = "9.0.2";
+  version = "10.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yWpOxzIk2n2yK8B+88+qGPi4aQDRhy4pETu87wCToh4=";
+    hash = "sha256-2QPg1RJivw+HgoQc8W6qbX4+HxLq41q0HC4xiDfGY38=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isLinux [
