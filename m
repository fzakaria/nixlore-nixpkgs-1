From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbgui: 0.15.2.0 -> 0.15.3.0
Date: Wed, 09 Jul 2025 09:44:27 +0000
Message-ID: <423734.patch.06782187cd9e@nixpkgs.nixlore.dev>
In-Reply-To: <423734@nixpkgs.nixlore.dev>
References: <423734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423734/commits/06782187cd9e39374a9f96e23bb33c382a409933
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdbgui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
index c988bad2c7f8..ac4450076f54 100644
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ b/pkgs/development/tools/misc/gdbgui/default.nix
@@ -13,7 +13,7 @@
 buildPythonApplication rec {
   pname = "gdbgui";
 
-  version = "0.15.2.0";
+  version = "0.15.3.0";
   format = "setuptools";
 
   buildInputs = [ gdb ];
@@ -27,7 +27,7 @@ buildPythonApplication rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vmMlRmjFqhs3Vf+IU9IDtJzt4dZ0yIOmXIVOx5chZPA=";
+    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
   };
 
   postPatch = ''
