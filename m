From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] handheld-daemon: trim out trailing whitespace
Date: Sat, 13 Apr 2024 14:17:34 +0000
Message-ID: <303846.patch.20753a73d1a2@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/20753a73d1a20cf5b67bc7cc51572807c0eda9fc
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index b734034a439d..db6c46a7e805 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -41,9 +41,9 @@ python3.pkgs.buildPythonApplication rec {
     # handheld-daemon contains a fork of the python module `hid`, so this hook
     # is borrowed from the `hid` derivation.
     substituteInPlace src/hhd/controller/lib/hid.py \
-      --replace-fail libhidapi ${hidapi}/lib/libhidapi
-      
-    hidapi=${hidapi}/lib/
+    --replace-fail libhidapi ${hidapi}/lib/libhidapi
+
+        hidapi=${hidapi}/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
   '';
 
