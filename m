From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop milahu
Date: Wed, 25 Dec 2024 11:11:48 +0000
Message-ID: <368094.patch.9edf772d70df@nixpkgs.nixlore.dev>
In-Reply-To: <368094@nixpkgs.nixlore.dev>
References: <368094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368094/commits/9edf772d70dfd062f6c8254fe4ecd3722e17a8af
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was banned from the project in 2023-02.
---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/applications/maui/booth.nix                           | 2 +-
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 1 -
 pkgs/development/libraries/qt-6/qtModule.nix               | 1 -
 pkgs/development/python-modules/slugid/default.nix         | 2 +-
 5 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e55b7c07349f..b56630427149 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14811,12 +14811,6 @@
     name = "Marcin Mikuła";
     keys = [ { fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37"; } ];
   };
-  milahu = {
-    email = "milahu@gmail.com";
-    github = "milahu";
-    githubId = 12958815;
-    name = "Milan Hauth";
-  };
   milesbreslin = {
     email = "milesbreslin@gmail.com";
     github = "MilesBreslin";
diff --git a/pkgs/applications/maui/booth.nix b/pkgs/applications/maui/booth.nix
index 1d9a8e9568df..adf9a1b68cdf 100644
--- a/pkgs/applications/maui/booth.nix
+++ b/pkgs/applications/maui/booth.nix
@@ -53,6 +53,6 @@ mkDerivation {
     mainProgram = "booth";
     homepage = "https://invent.kde.org/maui/booth";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ milahu ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index e183b35393d7..7065eae8e631 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -322,7 +322,6 @@ stdenv.mkDerivation rec {
       lgpl3Plus
     ];
     maintainers = with maintainers; [
-      milahu
       nickcao
       LunNova
     ];
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index afcabcd02dc0..a4813a0c29e6 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation (
         lgpl3Plus
       ];
       maintainers = with maintainers; [
-        milahu
         nickcao
       ];
       platforms = platforms.unix;
diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index cc695e5f2dbd..3e9a885a6023 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     description = "URL-safe base64 UUID encoder for generating 22 character slugs";
     homepage = "https://github.com/taskcluster/slugid.py";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ milahu ];
+    maintainers = with maintainers; [ ];
   };
 }
