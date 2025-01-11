From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.lazr-delegates: 2.1.0 -> 2.1.1
Date: Sat, 11 Jan 2025 08:00:05 +0000
Message-ID: <372858.patch.66fb680612ab@nixpkgs.nixlore.dev>
In-Reply-To: <372858@nixpkgs.nixlore.dev>
References: <372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372858/commits/66fb680612ab37bd933ae0822aa6c0db38970ff8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/lazr.delegates/tree/NEWS.rst?h=2.1.1
---
 pkgs/development/python-modules/lazr/delegates.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lazr/delegates.nix b/pkgs/development/python-modules/lazr/delegates.nix
index 1ebec55d7d16..22e8de879666 100644
--- a/pkgs/development/python-modules/lazr/delegates.nix
+++ b/pkgs/development/python-modules/lazr/delegates.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-delegates";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "lazr.delegates";
+    pname = "lazr_delegates";
     inherit version;
-    hash = "sha256-UNT7iHK5UuV6SOEmEOVQ+jBm7rV8bGx1tqUUJBi6wZw=";
+    hash = "sha256-rs6yYW5Rtz8yf78SxOwrfXZwy4IL1eT2hRIV+3lsAtw=";
   };
 
   nativeBuildInputs = [ setuptools ];
