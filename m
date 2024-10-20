From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 24.35.30872.22 -> 24.35.30872.25
Date: Sun, 20 Oct 2024 04:31:42 +0000
Message-ID: <349919.patch.968586d1be3d@nixpkgs.nixlore.dev>
In-Reply-To: <349919@nixpkgs.nixlore.dev>
References: <349919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349919/commits/968586d1be3d00714831418baec15787ecb4961a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/intel-compute-runtime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
index 8eed47235f06..17f1f49696d8 100644
--- a/pkgs/os-specific/linux/intel-compute-runtime/default.nix
+++ b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "24.35.30872.22";
+  version = "24.35.30872.25";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     rev = version;
-    hash = "sha256-OI1pyH6g4U6FI2zE63oU9y8e39VgZUO0tSIOsOOon88=";
+    hash = "sha256-D8guPCeGH7O8knS5a/dBfYpynYf+4Sx8wjmYaCbEjrs=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
