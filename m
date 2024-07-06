From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nrfutil: use pytest instead of nose
Date: Sat, 06 Jul 2024 23:22:48 +0000
Message-ID: <325134.patch.1b22329bc0fb@nixpkgs.nixlore.dev>
In-Reply-To: <325134@nixpkgs.nixlore.dev>
References: <325134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325134/commits/1b22329bc0fb9cdc37b1689cbaf5a2b1e8209d82
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/nrfutil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/nrfutil/default.nix b/pkgs/development/tools/misc/nrfutil/default.nix
index 3b30c3d4dca4..43fb33958de0 100644
--- a/pkgs/development/tools/misc/nrfutil/default.nix
+++ b/pkgs/development/tools/misc/nrfutil/default.nix
@@ -34,7 +34,7 @@ buildPythonApplication rec {
 
   nativeCheckInputs = [
     behave
-    nose
+    pytestCheckHook
   ];
 
   # Workaround: pythonRelaxDepsHook doesn't work for this.
