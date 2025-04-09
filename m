From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ckzg: 2.1.0 -> 2.1.1
Date: Wed, 09 Apr 2025 04:57:53 +0000
Message-ID: <397283.patch.42c80270254d@nixpkgs.nixlore.dev>
In-Reply-To: <397283@nixpkgs.nixlore.dev>
References: <397283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397283/commits/42c80270254d4852b285b3cecfa89f90b0d7b828
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ckzg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
index d9d1993eef1b..37e1d20a2b06 100644
--- a/pkgs/development/python-modules/ckzg/default.nix
+++ b/pkgs/development/python-modules/ckzg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ckzg";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "c-kzg-4844";
     tag = "v${version}";
-    hash = "sha256-gmH3JR05LkZvjYXf25Ar3rfh9DqabqJr7Vpe1QuRqNA=";
+    hash = "sha256-U7UwKhXrf3uEjvHaQgGS7NAUrtTrbsXYKIHKy/VYA7M=";
   };
 
   build-system = [ setuptools ];
