From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyqt6: build QtPdf module
Date: Tue, 08 Apr 2025 14:26:39 +0000
Message-ID: <397111.patch.56908fc4a5e6@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111/commits/56908fc4a5e6eb582ff8c1f9c861bad94a2febb3
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index ad7ee1e1ff61..925f1eb2bc18 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -99,6 +99,7 @@ buildPythonPackage rec {
       qmake
       qtquick3d
       qtquicktimeline
+      qtwebengine
     ]
     # ++ lib.optional withConnectivity qtconnectivity
     ++ lib.optional withMultimedia qtmultimedia
@@ -141,6 +142,7 @@ buildPythonPackage rec {
       "PyQt6.QtWidgets"
       "PyQt6.QtGui"
       "PyQt6.QtQuick"
+      "PyQt6.QtPdf"
     ]
     ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
     ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
