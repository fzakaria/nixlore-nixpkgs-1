From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.tokentrim: unstable-2023-09-07 -> 0.1.13
Date: Wed, 17 Jan 2024 20:46:10 +0000
Message-ID: <281627.patch.45b34474978c@nixpkgs.nixlore.dev>
In-Reply-To: <281627@nixpkgs.nixlore.dev>
References: <281627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281627/commits/45b34474978c64a29795e0200f7150385531088c
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/tokentrim/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tokentrim/default.nix b/pkgs/development/python-modules/tokentrim/default.nix
index c830d29b8a94..9588fadd6cb5 100644
--- a/pkgs/development/python-modules/tokentrim/default.nix
+++ b/pkgs/development/python-modules/tokentrim/default.nix
@@ -5,16 +5,16 @@
 , tiktoken
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "tokentrim";
-  version = "unstable-2023-09-07";
-  format = "pyproject";
+  version = "0.1.13";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KillianLucas";
-    repo = "tokentrim";
-    rev = "e98ad3a2ca0e321a7347f76c30be584175495139";
-    hash = "sha256-95xitHnbFFaj0xPuLMWvIvuJzoCO3VSd592X1RI9h3A=";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-zr2SLT3MBuMD98g9fdS0mLuijcssRQ/S3+tCq2Cw1/4=";
   };
 
   nativeBuildInputs = [
