From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] handheld-daemon: fix indenting
Date: Sat, 13 Apr 2024 14:17:35 +0000
Message-ID: <303846.patch.cb2fa9a66110@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846/commits/cb2fa9a66110a6deb4f66c2dfd146b2895f932bd
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index db6c46a7e805..ad0554bec36d 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -41,9 +41,9 @@ python3.pkgs.buildPythonApplication rec {
     # handheld-daemon contains a fork of the python module `hid`, so this hook
     # is borrowed from the `hid` derivation.
     substituteInPlace src/hhd/controller/lib/hid.py \
-    --replace-fail libhidapi ${hidapi}/lib/libhidapi
+      --replace-fail libhidapi ${hidapi}/lib/libhidapi
 
-        hidapi=${hidapi}/lib/
+    hidapi=${hidapi}/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
   '';
 
