From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pip: 24.0 -> 24.3.1
Date: Thu, 26 Dec 2024 08:12:29 +0000
Message-ID: <368263.patch.c207109f7208@nixpkgs.nixlore.dev>
In-Reply-To: <368263@nixpkgs.nixlore.dev>
References: <368263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368263/commits/c207109f72084bc09bf2ba41cc6004f8fe45870a
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 97043d7ca8d3..3d699d1147ea 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -30,14 +30,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pip";
-    version = "24.0";
+    version = "24.3.1";
     format = "pyproject";
 
     src = fetchFromGitHub {
       owner = "pypa";
       repo = pname;
       rev = "refs/tags/${version}";
-      hash = "sha256-yojk2T5wuPkS1OKusilj253AT+xyKwXCWKBNUEH2Mgo=";
+      hash = "sha256-tlsZHI6WlWLyUkGuFaBQuXfEWzHJAkhN3wNiGIWtz9M=";
     };
 
     postPatch = ''
