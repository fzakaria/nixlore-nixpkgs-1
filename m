From: "Jack" <allee.jack1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: version unchanged (2.9.8) pinned to numpy_1 to fix issue 371164
Date: Fri, 21 Mar 2025 16:13:15 +0000
Message-ID: <391888.patch.47732e555735@nixpkgs.nixlore.dev>
In-Reply-To: <391888@nixpkgs.nixlore.dev>
References: <391888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391888/commits/47732e55573579c2627689bbf36f9f94b34dda3d
X-GitHub-Login: oxgen1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 99276583d755..41920b00b71b 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -48,7 +48,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     pyqt5
-    numpy
+    numpy_1
     psutil
     cython
     pyzmq
