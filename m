From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keke: 0.1.4 -> 0.2.0
Date: Tue, 25 Feb 2025 12:44:00 +0000
Message-ID: <385005.patch.5700330e5f35@nixpkgs.nixlore.dev>
In-Reply-To: <385005@nixpkgs.nixlore.dev>
References: <385005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385005/commits/5700330e5f357464d12ceb647f13814f044d508b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keke/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keke/default.nix b/pkgs/development/python-modules/keke/default.nix
index d6fdb3549d80..dbbb45f88381 100644
--- a/pkgs/development/python-modules/keke/default.nix
+++ b/pkgs/development/python-modules/keke/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "keke";
-  version = "0.1.4";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qGU7fZk23a4I0eosKY5eNqUOs3lwXj90qwix9q44MaA=";
+    hash = "sha256-H0U6DgZOHKtkPnF/xSNqBGPnD4BViP0JBKpehKKTTzs=";
   };
 
   installCheckPhase = ''
