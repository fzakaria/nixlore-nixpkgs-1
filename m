From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] settngs: init at 0.7.2
Date: Sun, 15 Oct 2023 13:38:36 +0000
Message-ID: <261218.patch.58e5881c386c@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/58e5881c386c8065c689e62e0a31fd3d961b2f85
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library is an attempt to merge reading flags/options from the commandline (argparse) and settings from a file (json).
---
 pkgs/development/python-modules/settngs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/settngs/default.nix b/pkgs/development/python-modules/settngs/default.nix
index 508187a2963e..c0b5947f809b 100644
--- a/pkgs/development/python-modules/settngs/default.nix
+++ b/pkgs/development/python-modules/settngs/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "A library for managing settings";
     homepage = "https://github.com/lordwelch/settngs";
     license = licenses.mit;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
