From: "SEbbaDK" <sebbadk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashfocus: Add missing procps dependency
Date: Thu, 12 Sep 2024 10:32:57 +0000
Message-ID: <341358.patch.f9acaa00195a@nixpkgs.nixlore.dev>
In-Reply-To: <341358@nixpkgs.nixlore.dev>
References: <341358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341358/commits/f9acaa00195af15c1a7bc52d90cc2fc183af6d79
X-GitHub-Login: SEbbaDK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/flashfocus/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/flashfocus/default.nix b/pkgs/misc/flashfocus/default.nix
index 8c7fb067f1ab..70bcb37c191c 100644
--- a/pkgs/misc/flashfocus/default.nix
+++ b/pkgs/misc/flashfocus/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, fetchPypi, netcat-openbsd, nix-update-script }:
+{ lib, python3Packages, fetchPypi, netcat-openbsd, nix-update-script, procps }:
 
 python3Packages.buildPythonApplication rec {
   pname = "flashfocus";
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
     xpybutil
     marshmallow
     pyyaml
+    procps
   ];
 
   # Tests require access to a X session
