From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xvfbwrapper: 0.2.9 -> 0.2.10
Date: Sat, 22 Mar 2025 05:56:20 +0000
Message-ID: <392016.patch.813489269a1d@nixpkgs.nixlore.dev>
In-Reply-To: <392016@nixpkgs.nixlore.dev>
References: <392016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392016/commits/813489269a1db3e7edde866b20424f0b3a9ebac0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xvfbwrapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xvfbwrapper/default.nix b/pkgs/development/python-modules/xvfbwrapper/default.nix
index 148a3de0371b..2b7e7d63cb53 100644
--- a/pkgs/development/python-modules/xvfbwrapper/default.nix
+++ b/pkgs/development/python-modules/xvfbwrapper/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "xvfbwrapper";
-  version = "0.2.9";
+  version = "0.2.10";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "097wxhvp01ikqpg1z3v8rqhss6f1vwr399zpz9a05d2135bsxx5w";
+    sha256 = "sha256-1mLPjyZu/T0KHAIu67jSwECD1uh/2BOS+1QA2VA27Yw=";
   };
   propagatedBuildInputs = [ xorg.xvfb ];
 
