From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: drop maintainership of packages I don't really maintain
Date: Thu, 03 Jul 2025 21:17:12 +0000
Message-ID: <422219.patch.5af05b24fc60@nixpkgs.nixlore.dev>
In-Reply-To: <422219@nixpkgs.nixlore.dev>
References: <422219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422219/commits/5af05b24fc607ebc3d6e76d49b3754d5eec8754d
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/seafile.nix                                         | 1 -
 pkgs/applications/kde/ktouch.nix                                | 2 +-
 pkgs/by-name/se/seafile-server/package.nix                      | 1 -
 pkgs/by-name/se/seahub/package.nix                              | 1 -
 pkgs/development/python-modules/django-formtools/default.nix    | 1 -
 .../python-modules/django-simple-captcha/default.nix            | 1 -
 pkgs/development/python-modules/django-statici18n/default.nix   | 1 -
 7 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/tests/seafile.nix b/nixos/tests/seafile.nix
index 85ff857535fe..c82c5cac3de8 100644
--- a/nixos/tests/seafile.nix
+++ b/nixos/tests/seafile.nix
@@ -14,7 +14,6 @@ in
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       kampfschlaefer
-      schmittlauch
     ];
   };
 
diff --git a/pkgs/applications/kde/ktouch.nix b/pkgs/applications/kde/ktouch.nix
index 6256fd174bf5..08f4f58262d0 100644
--- a/pkgs/applications/kde/ktouch.nix
+++ b/pkgs/applications/kde/ktouch.nix
@@ -31,7 +31,7 @@ mkDerivation {
   meta = {
     homepage = "https://apps.kde.org/ktouch/";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.schmittlauch ];
+    maintainers = [ ];
     description = "Touch typing tutor from the KDE software collection";
     mainProgram = "ktouch";
   };
diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix
index 35f2ca2378d0..f6a0b61af28b 100644
--- a/pkgs/by-name/se/seafile-server/package.nix
+++ b/pkgs/by-name/se/seafile-server/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation {
     license = licenses.agpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      schmittlauch
       melvyn2
     ];
     mainProgram = "seaf-server";
diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
index 3889dfe80f52..b3c8baf90114 100644
--- a/pkgs/by-name/se/seahub/package.nix
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -80,7 +80,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/haiwen/seahub";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      schmittlauch
       melvyn2
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
index 5f74ef1802cb..6428cec5ae2f 100644
--- a/pkgs/development/python-modules/django-formtools/default.nix
+++ b/pkgs/development/python-modules/django-formtools/default.nix
@@ -40,7 +40,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/jazzband/django-formtools/blob/master/docs/changelog.rst";
     license = licenses.bsd3;
     maintainers = with maintainers; [
-      schmittlauch
     ];
   };
 }
diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
index 210f1005bb58..a357a92ad576 100644
--- a/pkgs/development/python-modules/django-simple-captcha/default.nix
+++ b/pkgs/development/python-modules/django-simple-captcha/default.nix
@@ -60,7 +60,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       mrmebelman
-      schmittlauch
     ];
   };
 }
diff --git a/pkgs/development/python-modules/django-statici18n/default.nix b/pkgs/development/python-modules/django-statici18n/default.nix
index d7b2e85fe2a3..9db592a84c7e 100644
--- a/pkgs/development/python-modules/django-statici18n/default.nix
+++ b/pkgs/development/python-modules/django-statici18n/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/zyegfryed/django-statici18n";
     license = licenses.bsd3;
     maintainers = with maintainers; [
-      schmittlauch
     ];
   };
 }
