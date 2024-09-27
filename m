From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.tlsh: 4.10.0 -> 4.12.0
Date: Fri, 27 Sep 2024 03:10:40 +0000
Message-ID: <344783.patch.22318fa4864c@nixpkgs.nixlore.dev>
In-Reply-To: <344783@nixpkgs.nixlore.dev>
References: <344783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344783/commits/22318fa4864c22cdb90c68dc5ce0c57ab9b4efe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index 8bc321100aeb..3352620758a9 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "tlsh";
-  version = "4.10.0";
+  version = "4.12.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "trendmicro";
     repo = "tlsh";
-    rev = version;
-    hash = "sha256-9Vkj7a5xU/coFyM/8i8JB0DdnbgDAEMOjmmMF8ckKuE=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Ht4LkcNmxPEvzFHXeS/XhPt/xo+0sE4RBcLCn9N/zwE=";
   };
 
   nativeBuildInputs = [ cmake ];
