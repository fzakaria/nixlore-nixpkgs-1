From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] pyinstaller-hooks-contrib: init at 2023.09
Date: Sun, 15 Oct 2023 13:38:35 +0000
Message-ID: <261218.patch.10dc3b4c01f5@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/10dc3b4c01f58bdc2b26b63e8a77cd7288361f17
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collection of hooks for many packages, and allows PyInstaller to work with these packages seamlessly.
---
 .../python-modules/pyinstaller-hooks-contrib/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
index 976aa92d428b..36212162e1ee 100644
--- a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Community maintained hooks for PyInstaller";
     homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
     license = licenses.gpl2;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
