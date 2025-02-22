From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oci-cli, python3Packages.oci: add adamcstephens as maintainer
Date: Sat, 22 Feb 2025 04:32:31 +0000
Message-ID: <384148.patch.4a22ccb00fbe@nixpkgs.nixlore.dev>
In-Reply-To: <384148@nixpkgs.nixlore.dev>
References: <384148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384148/commits/4a22ccb00fbe45a091560a98c92d7ecaac6fa2e8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix             | 5 ++++-
 pkgs/development/python-modules/oci/default.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 1799ffe36e1e..b12cf5be165d 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -96,6 +96,9 @@ py.pkgs.buildPythonApplication rec {
       asl20 # or
       upl
     ];
-    maintainers = with maintainers; [ ilian ];
+    maintainers = with maintainers; [
+      adamcstephens
+      ilian
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index f2e8cd0bac85..59de6db60323 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -52,6 +52,9 @@ buildPythonPackage rec {
       asl20 # or
       upl
     ];
-    maintainers = with lib.maintainers; [ ilian ];
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      ilian
+    ];
   };
 }
