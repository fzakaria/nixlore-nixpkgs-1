From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbraiding: 1.2 -> 1.3
Date: Wed, 30 Oct 2024 03:45:55 +0000
Message-ID: <352269.patch.8f8898d79462@nixpkgs.nixlore.dev>
In-Reply-To: <352269@nixpkgs.nixlore.dev>
References: <352269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352269/commits/8f8898d79462a9f568b1d84b88ab9aa94c9a5040
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/libbraiding/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/libbraiding/default.nix b/pkgs/development/libraries/science/math/libbraiding/default.nix
index 2ee2e831f6e6..8cd283aa6f1e 100644
--- a/pkgs/development/libraries/science/math/libbraiding/default.nix
+++ b/pkgs/development/libraries/science/math/libbraiding/default.nix
@@ -4,14 +4,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.2";
+  version = "1.3";
   pname = "libbraiding";
 
   src = fetchFromGitHub {
     owner = "miguelmarco";
     repo = "libbraiding";
     rev = version;
-    sha256 = "sha256-cgg6rvlOvFqGjgbw6i7QXS+tqvfFd1MkPCEjnW/FyFs=";
+    sha256 = "sha256-JZKNM9qsyAyNiayx4xllf3QNNS7JrKSybBwERy4FvNI=";
   };
 
   nativeBuildInputs = [
