From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm: 0.24.2 -> 0.25
Date: Thu, 08 May 2025 02:12:34 +0000
Message-ID: <405112.patch.7ad33e66f485@nixpkgs.nixlore.dev>
In-Reply-To: <405112@nixpkgs.nixlore.dev>
References: <405112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405112/commits/7ad33e66f4855fe06f39cf21df8d57cc9eaddf1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 26877a858eed..aa2515f19c73 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -24,7 +24,7 @@
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.24.2";
+    version = "0.25";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -35,7 +35,7 @@ let
       owner = "simonw";
       repo = "llm";
       tag = version;
-      hash = "sha256-G5XKau8sN/AW9icSmJW9ht0wP77QdJkT5xmn7Ej4NeU=";
+      hash = "sha256-iH1P0VdpwIItY1In7vlM0Sn44Db23TqFp8GZ79/GMJs=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
