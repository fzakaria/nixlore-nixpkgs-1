From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mss: 9.0.2 -> 10.0.0 (#359644)
Date: Sat, 30 Nov 2024 17:21:56 +0000
Message-ID: <360496.patch.eb31e4e439d3@nixpkgs.nixlore.dev>
In-Reply-To: <360496@nixpkgs.nixlore.dev>
References: <360496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360496/commits/eb31e4e439d3f806e29871198342c6d21b4f3c21
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BoboTiG/python-mss/blob/v10.0.0/CHANGELOG.md?rgh-link-date=2024-11-27T18%3A33%3A05Z
(cherry picked from commit 39a078a3ef580c6fff40ef8d7651ddd7c2fcc39c)
---
 pkgs/development/python-modules/mss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index 8be69129140f..5cd33026449e 100644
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
 
   patches = lib.optionals stdenv.isLinux [
