From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytubefix: 5.7.0 -> 6.3.4
Date: Sat, 20 Jul 2024 18:50:22 +0000
Message-ID: <328715.patch.47415bd05aa5@nixpkgs.nixlore.dev>
In-Reply-To: <328715@nixpkgs.nixlore.dev>
References: <328715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328715/commits/47415bd05aa568d4ab245cd134c754562467e942
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytubefix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
index 146eca77fbb9..b9836d0f6483 100644
--- a/pkgs/development/python-modules/pytubefix/default.nix
+++ b/pkgs/development/python-modules/pytubefix/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pytubefix";
-  version = "5.7.0";
+  version = "6.3.4";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5VnJXQo/VjeGB9Kpazg/MHU8m4Kh/JVd43HXitpk0Mk=";
+    hash = "sha256-DV/wH7lT8ivMYQkzZ9JhmA9mihkAnePtzvHjJUFF8cs=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
