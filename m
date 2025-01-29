From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 24.52.32224.5 -> 24.52.32224.8
Date: Wed, 29 Jan 2025 12:53:42 +0000
Message-ID: <377742.patch.d0c738738589@nixpkgs.nixlore.dev>
In-Reply-To: <377742@nixpkgs.nixlore.dev>
References: <377742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377742/commits/d0c738738589bf6bf82d63da118244c9a1547da7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index e23cab5ffb20..4f008c9090f9 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "24.52.32224.5";
+  version = "24.52.32224.8";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     rev = version;
-    hash = "sha256-Unoh33bZFsMCqJ2hWEYVEdMF2V/aSIDynThz1pUyM7Q=";
+    hash = "sha256-Me1RNerp/abBmceIte7ZTIxJdFdAr2yfjfDeL20SLSk=";
   };
 
   nativeBuildInputs = [
