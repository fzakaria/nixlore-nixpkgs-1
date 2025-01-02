From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mne-python: 1.8.0 -> 1.9.0; fix pname
Date: Thu, 02 Jan 2025 02:37:23 +0000
Message-ID: <370107.patch.45d27a97a5fd@nixpkgs.nixlore.dev>
In-Reply-To: <370107@nixpkgs.nixlore.dev>
References: <370107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370107/commits/45d27a97a5fd9eaa4463cbc23359f4987374d3f1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mne-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mne-python/default.nix b/pkgs/development/python-modules/mne-python/default.nix
index c74a4e63261e..a83da5b3ca61 100644
--- a/pkgs/development/python-modules/mne-python/default.nix
+++ b/pkgs/development/python-modules/mne-python/default.nix
@@ -21,8 +21,8 @@
 }:
 
 buildPythonPackage rec {
-  pname = "mne-python";
-  version = "1.8.0";
+  pname = "mne";
+  version = "1.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "mne-tools";
     repo = "mne-python";
     tag = "v${version}";
-    hash = "sha256-WPRTX8yB4oP/L5DjSq9M6WOmHJDpQv0sAbuosp7ZGVw=";
+    hash = "sha256-Y9xkp1tji0+muP8+HqogRj5TGKCtpJzapKYWtmGw+F0=";
   };
 
   postPatch = ''
