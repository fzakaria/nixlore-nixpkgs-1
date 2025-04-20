From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.webargs: 8.6.0 -> 8.7.0
Date: Sun, 20 Apr 2025 18:24:02 +0000
Message-ID: <400368.patch.a30083f421bc@nixpkgs.nixlore.dev>
In-Reply-To: <400368@nixpkgs.nixlore.dev>
References: <400368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400368/commits/a30083f421bc0d8153b438f42f723614e341ff71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webargs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webargs/default.nix b/pkgs/development/python-modules/webargs/default.nix
index 6f8287733b58..7bd96ac46a0f 100644
--- a/pkgs/development/python-modules/webargs/default.nix
+++ b/pkgs/development/python-modules/webargs/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage rec {
   pname = "webargs";
-  version = "8.6.0";
+  version = "8.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uNCYq5K9dMZZ7KcFr6MdaBR18hjLFcHlcnH6IQPAVHo=";
+    hash = "sha256-DGF97BntTx/2skfNc4VelJ2HBS1xkAk4tx8Mr9kvGRs=";
   };
 
   build-system = [ flit-core ];
