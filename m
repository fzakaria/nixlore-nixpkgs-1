From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scikit-learn: add sarahec as maintainer
Date: Wed, 09 Jul 2025 20:53:43 +0000
Message-ID: <423890.patch.af248d5207ac@nixpkgs.nixlore.dev>
In-Reply-To: <423890@nixpkgs.nixlore.dev>
References: <423890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423890/commits/af248d5207ac8723d69d4c9b4824a75b44624904
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/scikit-learn/scikit-learn/releases/tag/1.7.0
---
 pkgs/development/python-modules/scikit-learn/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 0e7f4f30795d..2c527ebdf037 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -114,6 +114,9 @@ buildPythonPackage rec {
       "https://scikit-learn.org/stable/whats_new/v${major}.${minor}.html#version-${dashVer}";
     homepage = "https://scikit-learn.org";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ davhau ];
+    maintainers = with lib.maintainers; [
+      davhau
+      sarahec
+    ];
   };
 }
