From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.tensile: 6.0.2 -> 6.2.0
Date: Tue, 23 Apr 2024 03:51:25 +0000
Message-ID: <306170.patch.de4023bc00a6@nixpkgs.nixlore.dev>
In-Reply-To: <306170@nixpkgs.nixlore.dev>
References: <306170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306170/commits/de4023bc00a61022ea8471ba868d345924e8e089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/tensile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index 6df403249e9a..abbac2227e13 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "tensile";
-  version = "6.0.2";
+  version = "6.2.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "Tensile";
     rev = "rocm-${version}";
-    hash = "sha256-B9/2Iw1chwDL6it1CKC8W8v4Qac/J2z9nwlpwjnllDc=";
+    hash = "sha256-tPfZ1kuRXaKRQfvI8qyNfS1JQx7DetQRSEe82u2Fq0s=";
   };
 
   buildInputs = [ setuptools ];
