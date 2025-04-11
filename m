From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scripttest: 2.0 -> 2.0.post1
Date: Fri, 11 Apr 2025 22:18:16 +0000
Message-ID: <398024.patch.836c30a46a65@nixpkgs.nixlore.dev>
In-Reply-To: <398024@nixpkgs.nixlore.dev>
References: <398024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398024/commits/836c30a46a6512f92347fa92a502efd8699dd89e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scripttest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scripttest/default.nix b/pkgs/development/python-modules/scripttest/default.nix
index d85fd6f5bd5b..800c669a8c07 100644
--- a/pkgs/development/python-modules/scripttest/default.nix
+++ b/pkgs/development/python-modules/scripttest/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "scripttest";
-  version = "2.0";
+  version = "2.0.post1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-xbFdNcRlwLxjcCvYS6Q2U+EXl+rtx31er4bvwgEpk2A=";
+    sha256 = "sha256-pgZ/H+rfSy7T5ZSwsy5BWJZA5/o5dHZapj1QhSDAv9w=";
   };
 
   buildInputs = [ pytest ];
