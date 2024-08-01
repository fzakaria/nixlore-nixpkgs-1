From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.homf: add missing `meta.license` attribute
Date: Thu, 01 Aug 2024 16:12:27 +0000
Message-ID: <331550.patch.db150cf9939c@nixpkgs.nixlore.dev>
In-Reply-To: <331550@nixpkgs.nixlore.dev>
References: <331550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331550/commits/db150cf9939c3974845db45d5a92209420559a05
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index 3bf4e0e7d60a..2e411eedc7e8 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     description = "Asset download tool for GitHub Releases, PyPi, etc.";
     mainProgram = "homf";
     homepage = "https://github.com/duckinator/homf";
+    license = licenses.mit;
     maintainers = with maintainers; [ nicoo ];
   };
 }
