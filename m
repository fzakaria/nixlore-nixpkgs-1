From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python312Packages.num2words: 0.5.13 -> 0.5.14
Date: Thu, 19 Dec 2024 12:46:55 +0000
Message-ID: <366521.patch.db3e62b1f2f3@nixpkgs.nixlore.dev>
In-Reply-To: <366521@nixpkgs.nixlore.dev>
References: <366521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366521/commits/db3e62b1f2f351bd31478fc3067a9de415d58a40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/num2words/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/num2words/default.nix b/pkgs/development/python-modules/num2words/default.nix
index cde2beff63bd..3e818f7c33f0 100644
--- a/pkgs/development/python-modules/num2words/default.nix
+++ b/pkgs/development/python-modules/num2words/default.nix
@@ -8,13 +8,13 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.5.13";
+  version = "0.5.14";
   format = "setuptools";
   pname = "num2words";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-owZHFvu/kNdcRJRQzr+8c6ahPmOyUx0JvezDqxoiCc8=";
+    hash = "sha256-sGbsGOVrZhajs4CGtXR9qvuqiGiyJqNhJ+BFHAzzecY=";
   };
 
   propagatedBuildInputs = [ docopt ];
