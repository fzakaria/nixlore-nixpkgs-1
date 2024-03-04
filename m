From: "Maximilian Knespel" <mxmlnkn@github.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.indexed-zstd: Remove redundant platforms.all
Date: Mon, 04 Mar 2024 12:30:46 +0000
Message-ID: <293224.patch.0870f17eda49@nixpkgs.nixlore.dev>
In-Reply-To: <293224@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224/commits/0870f17eda49bdaf11f4b8a39d05429696c03796
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/indexed-zstd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
index 531cec1f9212..fee2bf675cb4 100644
--- a/pkgs/development/python-modules/indexed-zstd/default.nix
+++ b/pkgs/development/python-modules/indexed-zstd/default.nix
@@ -33,6 +33,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/martinellimarco/indexed_zstd";
     license = licenses.mit;
     maintainers = with lib.maintainers; [ mxmlnkn ];
-    platforms = platforms.all;
   };
 }
