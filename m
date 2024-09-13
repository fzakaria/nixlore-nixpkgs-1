From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm: 0.15 -> 0.16
Date: Fri, 13 Sep 2024 12:52:22 +0000
Message-ID: <341582.patch.8f75dd40856d@nixpkgs.nixlore.dev>
In-Reply-To: <341582@nixpkgs.nixlore.dev>
References: <341582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341582/commits/8f75dd40856dc79cd07f92270ae3f64a1f4b9de2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 7c59d7c38911..bd5a3e34a4a4 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -25,7 +25,7 @@
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.15";
+    version = "0.16";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -36,7 +36,7 @@ let
       owner = "simonw";
       repo = "llm";
       rev = "refs/tags/${version}";
-      hash = "sha256-PPmbqY9+OYGs4U3z3LHs7a3BjQ0AlRY6J+SKmCY3bXk=";
+      hash = "sha256-ew8080Lv1ObjUaGicaGrj8IXXA7rtdgcWhp41O8gfVE=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
