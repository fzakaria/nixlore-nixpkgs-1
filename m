From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mujoco: 3.2.0 -> 3.2.1
Date: Tue, 06 Aug 2024 21:31:41 +0000
Message-ID: <332834.patch.11610c3432e3@nixpkgs.nixlore.dev>
In-Reply-To: <332834@nixpkgs.nixlore.dev>
References: <332834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332834/commits/11610c3432e3f51290939b7edfb783a8f4c75669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/google-deepmind/mujoco/compare/refs/tags/3.2.0...3.2.1

Changelog: https://github.com/google-deepmind/mujoco/releases/tag/3.2.1
---
 pkgs/development/python-modules/mujoco/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 569988aabb9d..06dbf2e5e2a3 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   # in the project's CI.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-R388jEIbzd60en1SRC8mKSSlvdW/xWl1xDnUET7QvKc=";
+    hash = "sha256-fLo4sQryDNNutDiNqWYHHNwS/bEBg4iQ/jwgyx1+ZsU=";
   };
 
   nativeBuildInputs = [
