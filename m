From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: unstable-2023-11-04 -> unstable-2024-02-10
Date: Sun, 11 Feb 2024 11:06:17 +0000
Message-ID: <288003.patch.a0ed5ded4ea6@nixpkgs.nixlore.dev>
In-Reply-To: <288003@nixpkgs.nixlore.dev>
References: <288003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288003/commits/a0ed5ded4ea62564a3df38bf4bb2b95a82f4057a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ols/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
index cedaa46690aa..5df2c0eb9577 100644
--- a/pkgs/development/tools/ols/default.nix
+++ b/pkgs/development/tools/ols/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "ols";
-  version = "nightly-2023-11-04";
+  version = "nightly-2024-02-10";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
-    rev = "b19c24eb17e7c16bcfb3144665fd405fd5e580f3";
-    hash = "sha256-c8mHVdXbn7aRKI/QBIZvBvl4sCNK49q+crQmTCjptwM=";
+    rev = "7145764020fa463ee393b1f2701b1c151c162cce";
+    hash = "sha256-lhFiSGArklebVbZ14WHexGDM2jqkM32y/kMHniFIXfE=";
   };
 
   nativeBuildInputs = [
