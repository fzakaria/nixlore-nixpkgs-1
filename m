From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] zulu8: 8.0.{392,402} -> 8.0.422
Date: Tue, 17 Sep 2024 21:39:38 +0000
Message-ID: <342653.patch.44cdf2fe1c1f@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/44cdf2fe1c1f40fd1a453e41248a4e9f605619ac
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/8.nix | 32 +++++++++++++--------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
index 05411149da68..175519bb8ab4 100644
--- a/pkgs/development/compilers/zulu/8.nix
+++ b/pkgs/development/compilers/zulu/8.nix
@@ -8,35 +8,35 @@ callPackage ./common.nix ({
   # Note that the latest build may differ by platform
   dists = {
     x86_64-linux = {
-      zuluVersion = "8.76.0.17";
-      jdkVersion = "8.0.402";
+      zuluVersion = "8.80.0.17";
+      jdkVersion = "8.0.422";
       hash =
-        if enableJavaFX then "sha256-29aDAu8WVYQFSpMUFq4gG64BBz/ei/VDMg72xrpB9w4="
-        else "sha256-34DI6O7T8iqDHsX63S3xk+BKDu8IHRRWNvtxpsnUJEk=";
+        if enableJavaFX then "sha256-Ls2sHCtP9htBIDwq5fNDRA3/bGN0bzaMp6nNkjU1zx8="
+        else "sha256-YNxnNOFvTc0S3jt4F3UREi2196W7wSBmwieNJl7qamo=";
     };
 
     aarch64-linux = {
-      zuluVersion = "8.74.0.17";
-      jdkVersion = "8.0.392";
+      zuluVersion = "8.80.0.17";
+      jdkVersion = "8.0.422";
       hash =
-        if enableJavaFX then throw "JavaFX is not available for aarch64-linux"
-        else "sha256-xESdKEmfkiE657X/xclwsJR5M+P72BpWErtAcYMcK0Y=";
+        if enableJavaFX then "sha256-aVBleFrj4OpUJh82rM8XQGy9SzGqjaeOBo20nAbtpJo="
+        else "sha256-C5ebWtKAyKexOuEf4yM1y5tQZ2ICxREObwvMrcz5TXE=";
     };
 
     x86_64-darwin = {
-      zuluVersion = "8.76.0.17";
-      jdkVersion = "8.0.402";
+      zuluVersion = "8.80.0.17";
+      jdkVersion = "8.0.422";
       hash =
-        if enableJavaFX then "sha256-oqFpKeWwfiXr3oX78LGvAyDGAAS2GON2gAm6fHGH7Ow="
-        else "sha256-edZqDEsydQCDEwC1ZCDF/MjWVTnuQNWcKR2k/RjaIEI=";
+        if enableJavaFX then "sha256-7NB0OH194nZdpIGyX8gLxJzjJdi2UIxmGsGI5M0yqJ4="
+        else "sha256-vyB1Fepnpwsi9KjwFjEF+YbiCgmqZcirZu0zmRAp8PA=";
     };
 
     aarch64-darwin = {
-      zuluVersion = "8.76.0.17";
-      jdkVersion = "8.0.402";
+      zuluVersion = "8.80.0.17";
+      jdkVersion = "8.0.422";
       hash =
-        if enableJavaFX then "sha256-UCWRXCz4v381IWzWPDYzwJwbhsmZOYxKPLGJBQGjPmc="
-        else "sha256-0VPlOuNB39gDnU+pK0DGTSUjTHTtYoxaRg3YD2LyLXg=";
+        if enableJavaFX then "sha256-JuQkY923tizx5HQo4WC3YCk75a4qHJYNRFKpZ8XES58="
+        else "sha256-Q/hU2ICVwmJehrXmACm4/X48ULTqM6WSc55JDVgkBvM=";
     };
   };
 } // builtins.removeAttrs args [ "callPackage" ])
