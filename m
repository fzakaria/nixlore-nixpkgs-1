From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt[56]-sip.meta.homepage: update
Date: Sat, 14 Sep 2024 08:34:03 +0000
Message-ID: <341775.patch.19d0b8045cb9@nixpkgs.nixlore.dev>
In-Reply-To: <341775@nixpkgs.nixlore.dev>
References: <341775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341775/commits/19d0b8045cb9ae4776e59c5806e836bc4d811d43
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to archive.org, the old homepage has been a 500 for more
than a month, and at the last capture before that, it redirected here.
---
 pkgs/development/python-modules/pyqt/pyqt6-sip.nix | 2 +-
 pkgs/development/python-modules/pyqt/sip.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
index f723cc774e8b..e4b6c28d8b53 100644
--- a/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
+++ b/pkgs/development/python-modules/pyqt/pyqt6-sip.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python bindings for Qt5";
-    homepage = "https://www.riverbankcomputing.com/software/sip/";
+    homepage = "https://github.com/Python-SIP/sip";
     license = licenses.gpl3Only;
     inherit (mesa.meta) platforms;
     maintainers = with maintainers; [ LunNova ];
diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
index a9042856e466..1666943de5bc 100644
--- a/pkgs/development/python-modules/pyqt/sip.nix
+++ b/pkgs/development/python-modules/pyqt/sip.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python bindings for Qt5";
-    homepage = "https://www.riverbankcomputing.com/software/sip/";
+    homepage = "https://github.com/Python-SIP/sip";
     license = licenses.gpl3Only;
     inherit (mesa.meta) platforms;
     maintainers = with maintainers; [ sander ];
