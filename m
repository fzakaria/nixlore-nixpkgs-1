From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] beetsPackages.copyartifacts: Small consistency empty lines
Date: Thu, 08 May 2025 07:50:46 +0000
Message-ID: <405156.patch.b42b3495a0d8@nixpkgs.nixlore.dev>
In-Reply-To: <405156@nixpkgs.nixlore.dev>
References: <405156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405156/commits/b42b3495a0d89198a71221621e3b4492a186229c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/copyartifacts.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
index cdd55aa391d2..449e8e05c0ea 100644
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
@@ -30,9 +30,14 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     beets
   ];
-  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3Packages; [ six ];
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    six
+  ];
 
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
