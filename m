From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages: rustworkx 0.14.2 -> 0.15.1
Date: Thu, 24 Oct 2024 13:23:31 +0000
Message-ID: <350943.patch.eeb53309bb86@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/eeb53309bb8629c48163f08b2bf85e08a1b67f76
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rustworkx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index 3f17b45e2d20..2fa64b6d7bc4 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage rec {
   pname = "rustworkx";
-  version = "0.14.2";
+  version = "0.15.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = pname;
     rev = version;
-    hash = "sha256-gck5X6J4Yg5it/YCBsk/yZ5qXg/iwCEbyDIKfBTRxHM=";
+    hash = "sha256-0WYgShihTBM0e+MIhON0dnhZug6l280tZcVp3KF1Jq0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
-    hash = "sha256-FNCa5pshcnsYpjlz6yDITe2k0cHLTybj3rF34qrsRVU=";
+    hash = "sha256-AgHfCKLna30WERAFGEs8yRxxZHwvLzR+/S+ivwKHXXE=";
   };
 
   nativeBuildInputs = [
