From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.drf-yasg: 1.21.7 -> 1.21.8
Date: Thu, 17 Oct 2024 15:45:34 +0000
Message-ID: <349307.patch.e40871126a7d@nixpkgs.nixlore.dev>
In-Reply-To: <349307@nixpkgs.nixlore.dev>
References: <349307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349307/commits/e40871126a7dfb6257aa13eb164a6598a507701c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-yasg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-yasg/default.nix b/pkgs/development/python-modules/drf-yasg/default.nix
index 5870655c5b07..98046f8b5174 100644
--- a/pkgs/development/python-modules/drf-yasg/default.nix
+++ b/pkgs/development/python-modules/drf-yasg/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "drf-yasg";
-  version = "1.21.7";
+  version = "1.21.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TDuTBos9/KaWmrERFV5N1vey1oC5h3jej9Rgt4N72w0=";
+    hash = "sha256-y7f4HD0UDyIHOStLxd3mU4TutY4bfuoabWQd7C9zUqk=";
   };
 
   postPatch = ''
