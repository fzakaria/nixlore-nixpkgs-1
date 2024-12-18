From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] venera: 1.1.1 -> 1.1.2
Date: Wed, 18 Dec 2024 12:25:32 +0000
Message-ID: <366133.patch.89a944050dec@nixpkgs.nixlore.dev>
In-Reply-To: <366133@nixpkgs.nixlore.dev>
References: <366133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366133/commits/89a944050dec5e51f5eff16fdb16bfb3db85d378
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/venera/package.nix       | 12 ++++-----
 pkgs/by-name/ve/venera/pubspec.lock.json | 34 +++++++++++-------------
 2 files changed, 21 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ve/venera/package.nix b/pkgs/by-name/ve/venera/package.nix
index 25bb7db6b14e..e2c93b092fd0 100644
--- a/pkgs/by-name/ve/venera/package.nix
+++ b/pkgs/by-name/ve/venera/package.nix
@@ -9,27 +9,25 @@
 }:
 flutter327.buildFlutterApplication rec {
   pname = "venera";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "venera-app";
     repo = "venera";
     tag = "v${version}";
-    hash = "sha256-wahQ3SCuPCloJ7eB8U051aSLHXf8FyQv+fEq58fonj4=";
+    hash = "sha256-zf3KeSoMLmXdD0aEYRPN5IYy0LdMYpqOkCFDmLi2ix0=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   gitHashes = {
     desktop_webview_window = "sha256-15tw3gLN9e886QjBFuYP34KLD1lN8AmQYXVza5Bvs40=";
-    flutter_qjs = "sha256-IeOuw2oh3WpuYQgfE77BoPU8Qukp4l8SSmZtHebKU4M=";
-    flutter_to_arch = "sha256-DdP82Bdl58XW/BxMyWV3Vh4JYC2DNTjZcQB0fvw72fA=";
-    lodepng_flutter = "sha256-puw+eVe/ZtzV+PTsC0WmP0YLuWu5slFY0r0v/SHyzHI=";
+    flutter_qjs = "sha256-SvOgcZquwZ1/HWVkPVnD8Eo+jD3jjfkKsVleJpNaiV0=";
+    lodepng_flutter = "sha256-bGc9uXD1EQ/19OIZmR7a/YL9w93fNWdQF5S19LSwxZw=";
     photo_view = "sha256-Z+9xgvk8YS+bgCbBW7BBY72tV6JUq2kCX5OwKFK4YPE=";
     scrollable_positioned_list = "sha256-6XmBlNxE7DEqY2LsEFtVrshn2Xt55XnmaiTq+tiPInA=";
-    zip_flutter = "sha256-104/tGShkLAOYw9dC/yrt/qnm0NZ+Jk7nkbt3lPcYA8=";
     webdav_client = "sha256-Dz/4qW+cYGyNtK8S/abFslwQNroidgrHl7oJw3uXIqM=";
-    flutter_saf = "sha256-Blh2YxRlO3U/N6GmCnXhNevQYruWT1Zzl/P2gHSva6k=";
+    flutter_saf = "sha256-haY4eabTwUUBTpwenK0ILKpLggrtjVQszcmlpirEeTU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ve/venera/pubspec.lock.json b/pkgs/by-name/ve/venera/pubspec.lock.json
index 5fb541585bc2..ee6895dc7537 100644
--- a/pkgs/by-name/ve/venera/pubspec.lock.json
+++ b/pkgs/by-name/ve/venera/pubspec.lock.json
@@ -507,8 +507,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "ade0b9d",
-        "resolved-ref": "ade0b9d67331118c13a2b836684858e251512373",
+        "ref": "1657f62fe7545ac43a339e0a5ee2b82bacd81e9f",
+        "resolved-ref": "1657f62fe7545ac43a339e0a5ee2b82bacd81e9f",
         "url": "https://github.com/wgh136/flutter_qjs"
       },
       "source": "git",
@@ -538,8 +538,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "3315082b9f7055655610e4f6f136b69e48228c05",
-        "resolved-ref": "3315082b9f7055655610e4f6f136b69e48228c05",
+        "ref": "7637b8b67d0a831f3cd7e702b8173e300880d32e",
+        "resolved-ref": "7637b8b67d0a831f3cd7e702b8173e300880d32e",
         "url": "https://github.com/pkuislm/flutter_saf.git"
       },
       "source": "git",
@@ -554,12 +554,11 @@
     "flutter_to_arch": {
       "dependency": "direct dev",
       "description": {
-        "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "15bfead0380fda79b0256b37c73b886b0882f1bf",
-        "url": "https://github.com/wgh136/flutter_to_arch"
+        "name": "flutter_to_arch",
+        "sha256": "656cffc182b05af38aa96a1115931620b8865c4b0cfe00813b26fcff0875f2ab",
+        "url": "https://pub.dev"
       },
-      "source": "git",
+      "source": "hosted",
       "version": "1.0.0"
     },
     "flutter_to_debian": {
@@ -782,8 +781,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "d1c96cd6503103b3270dfe2f320d4a1c93780f53",
-        "resolved-ref": "d1c96cd6503103b3270dfe2f320d4a1c93780f53",
+        "ref": "9a784b193af5d55b2a35e58fa390bda3e4f35d00",
+        "resolved-ref": "9a784b193af5d55b2a35e58fa390bda3e4f35d00",
         "url": "https://github.com/venera-app/lodepng_flutter"
       },
       "source": "git",
@@ -1401,17 +1400,16 @@
     "zip_flutter": {
       "dependency": "direct main",
       "description": {
-        "path": ".",
-        "ref": "HEAD",
-        "resolved-ref": "d5721f1fd8179ee4a5db59f932ae7c89d94e12a0",
-        "url": "https://github.com/wgh136/zip_flutter"
+        "name": "zip_flutter",
+        "sha256": "955b53d58709fcd9feefbed3d41b5522bc5273e677603e9fc67017a81e568d24",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "0.0.1"
+      "source": "hosted",
+      "version": "0.0.5"
     }
   },
   "sdks": {
     "dart": ">=3.6.0 <4.0.0",
-    "flutter": ">=3.27.0"
+    "flutter": ">=3.27.1"
   }
 }
