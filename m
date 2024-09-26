From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linien-gui: fix build of new version
Date: Thu, 26 Sep 2024 06:41:48 +0000
Message-ID: <344588.patch.eae63b21c16d@nixpkgs.nixlore.dev>
In-Reply-To: <344588@nixpkgs.nixlore.dev>
References: <344588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344588/commits/eae63b21c16d13a6d29ac4d0054ae907b8924195
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linien-gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
index 1321fe076871..374bb6951dc3 100644
--- a/pkgs/by-name/li/linien-gui/package.nix
+++ b/pkgs/by-name/li/linien-gui/package.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     pyqt5
     superqt
     linien-client
+    requests
   ];
 
   dontWrapQtApps = true;
