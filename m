From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ta-lib: 0.4.0 -> 0.6.2
Date: Thu, 02 Jan 2025 11:24:26 +0000
Message-ID: <370195.patch.47e37c92c1e5@nixpkgs.nixlore.dev>
In-Reply-To: <370195@nixpkgs.nixlore.dev>
References: <370195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370195/commits/47e37c92c1e583fb6d5e9a1941b3a83cb4c6b487
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/ta-lib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
index 094b0004973f..16719d41bd86 100644
--- a/pkgs/by-name/ta/ta-lib/package.nix
+++ b/pkgs/by-name/ta/ta-lib/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "ta-lib";
-  version = "0.4.0";
+  version = "0.6.2";
   src = fetchFromGitHub {
-    owner = "rafa-dot-el";
-    repo = "talib";
-    rev = version;
-    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
+    owner = "TA-Lib";
+    repo = "ta-lib";
+    rev = "v${version}";
+    sha256 = "sha256-asTNJIdIq2pxQ0Lz+rbyDVBpghlsQqqvPy1HFi8BbN0=";
   };
 
   nativeBuildInputs = [
