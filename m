From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] Update
Date: Thu, 12 Dec 2024 01:59:28 +0000
Message-ID: <364423.patch.834f8ba17a0e@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/834f8ba17a0ea1ee583e787d423e1aa0e05cd7da
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/half/default.nix             | 2 +-
 pkgs/development/rocm-modules/6/hip-common/default.nix       | 2 +-
 pkgs/development/rocm-modules/6/hipblaslt/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/hipsparse/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/migraphx/default.nix         | 4 ++--
 pkgs/development/rocm-modules/6/mivisionx/default.nix        | 2 +-
 pkgs/development/rocm-modules/6/rccl/default.nix             | 4 ++--
 pkgs/development/rocm-modules/6/rdc/default.nix              | 2 +-
 pkgs/development/rocm-modules/6/rocalution/default.nix       | 4 ++--
 pkgs/development/rocm-modules/6/rocblas/default.nix          | 2 +-
 pkgs/development/rocm-modules/6/rocdbgapi/default.nix        | 2 +-
 pkgs/development/rocm-modules/6/rocfft/default.nix           | 4 ++--
 pkgs/development/rocm-modules/6/rocgdb/default.nix           | 4 ++--
 pkgs/development/rocm-modules/6/rocm-cmake/default.nix       | 4 ++--
 pkgs/development/rocm-modules/6/rocm-core/default.nix        | 2 +-
 pkgs/development/rocm-modules/6/rocm-docs-core/default.nix   | 4 ++--
 pkgs/development/rocm-modules/6/rocm-runtime/default.nix     | 4 ++--
 pkgs/development/rocm-modules/6/rocm-smi/default.nix         | 2 +-
 pkgs/development/rocm-modules/6/rocm-thunk/default.nix       | 4 ++--
 pkgs/development/rocm-modules/6/rocminfo/default.nix         | 2 +-
 pkgs/development/rocm-modules/6/rocmlir/default.nix          | 4 ++--
 pkgs/development/rocm-modules/6/rocprim/default.nix          | 4 ++--
 pkgs/development/rocm-modules/6/rocprofiler/default.nix      | 4 ++--
 pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix | 4 ++--
 pkgs/development/rocm-modules/6/rocrand/default.nix          | 4 ++--
 pkgs/development/rocm-modules/6/rocsolver/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/rocsparse/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/rocthrust/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/roctracer/default.nix        | 2 +-
 pkgs/development/rocm-modules/6/rocwmma/default.nix          | 2 +-
 pkgs/development/rocm-modules/6/rpp/default.nix              | 2 +-
 pkgs/development/rocm-modules/6/tensile/default.nix          | 4 ++--
 32 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/half/default.nix b/pkgs/development/rocm-modules/6/half/default.nix
index 19e22a49d492..ab2cd85d88a0 100644
--- a/pkgs/development/rocm-modules/6/half/default.nix
+++ b/pkgs/development/rocm-modules/6/half/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/hip-common/default.nix b/pkgs/development/rocm-modules/6/hip-common/default.nix
index 9460a54d174b..46f908c76e65 100644
--- a/pkgs/development/rocm-modules/6/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/6/hip-common/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
index a53cd5f5a419..c58c37f857e8 100644
--- a/pkgs/development/rocm-modules/6/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
@@ -18,13 +18,13 @@
 # Can also use cuBLAS
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblaslt";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipBLAS";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-Fq7o2sMmHlHIv9UKJw+u/h9K/ZhKVJWwosYTdYIsscA=";
+    hash = "sha256-X6I36tBg+ydyvyUKMs69uaQXdh0pe5F7kmdqDG1NGeE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/hipsparse/default.nix b/pkgs/development/rocm-modules/6/hipsparse/default.nix
index ef18ccd01acb..5a09b9b5a583 100644
--- a/pkgs/development/rocm-modules/6/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/hipsparse/default.nix
@@ -18,7 +18,7 @@
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "hipSPARSE";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-IKGqt+jo+aC1GvplAw+/onbHde+YpNLrYlYSbTRm/7g=";
+    hash = "sha256-Gwy+SPqhnMw/wSwex9WG9KtHCKonn/qIFGfWlpvdYtk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
index 52a84094fe4c..bcd85e53ba64 100644
--- a/pkgs/development/rocm-modules/6/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/6/migraphx/default.nix
@@ -48,7 +48,7 @@ let
   ]));
 in stdenv.mkDerivation (finalAttrs: {
   pname = "migraphx";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -62,7 +62,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "AMDMIGraphX";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-QUMBrWgcVmv8WfDDUOKGx9/EipihKXB3DsRxojWHLco=";
+    hash = "sha256-+raf3rhNABTl8zp70dHBL4KusNQeRkqRXW7SDY+wbeA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/mivisionx/default.nix b/pkgs/development/rocm-modules/6/mivisionx/default.nix
index bcbcdc829c0a..2bd3dfac288e 100644
--- a/pkgs/development/rocm-modules/6/mivisionx/default.nix
+++ b/pkgs/development/rocm-modules/6/mivisionx/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     else "cpu"
   );
 
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
index 7d9f5cc2e9dc..59e2af7b0126 100644
--- a/pkgs/development/rocm-modules/6/rccl/default.nix
+++ b/pkgs/development/rocm-modules/6/rccl/default.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rccl";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rccl";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-G0EQgNGStURRgZFX4wClsybjJmNeXAC1yLO7XxO+Coc=";
+    hash = "sha256-luOpdiHGwEnHqSiJoDIXADLUT/l/DnF9LRZW5OqJygY=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rdc/default.nix b/pkgs/development/rocm-modules/6/rdc/default.nix
index 33252b1a121b..c81c1e31dac0 100644
--- a/pkgs/development/rocm-modules/6/rdc/default.nix
+++ b/pkgs/development/rocm-modules/6/rdc/default.nix
@@ -40,7 +40,7 @@ let
   ]));
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rocalution/default.nix b/pkgs/development/rocm-modules/6/rocalution/default.nix
index be6810ba368d..3f6bc13b10e6 100644
--- a/pkgs/development/rocm-modules/6/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/6/rocalution/default.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocalution";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocALUTION";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-5CbI1uPW9FlwvsCTVAOznTqdLaEE8Ncuz4EwzwqUWmk=";
+    hash = "sha256-c59FIilYUgbal4QWpL8ZwmE+m1B7H3KKa55BgB/MUaU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index bbae2e0959e1..af192cfbaa16 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -41,7 +41,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocblas";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
index 760bb2eef1dc..44690174895d 100644
--- a/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/6/rocdbgapi/default.nix
@@ -37,7 +37,7 @@ let
   ]));
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rocfft/default.nix b/pkgs/development/rocm-modules/6/rocfft/default.nix
index fe739d13db42..3ab3b6a5ae76 100644
--- a/pkgs/development/rocm-modules/6/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/6/rocfft/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocFFT";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-qfVaP0rus9/hr6ZfiH27AuDt6EaXxUN9adl+j10MSms=";
+    hash = "sha256-prr/Nct0LozAwLuOC6gQjjTK4IxCQdeZotpc2ii3u4w=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocgdb/default.nix b/pkgs/development/rocm-modules/6/rocgdb/default.nix
index 56be42d0bd3b..031b17430c4b 100644
--- a/pkgs/development/rocm-modules/6/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/6/rocgdb/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
+    hash = "sha256-8XFG2NA3/jbOuI8ShReZVD6NIeoGzYyQBunUEPIbWPg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
index a8261ff4315a..359d05872e93 100644
--- a/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-cmake/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-xX0dEK+IitEBe0MuB3LHFZFRrQVmSI3+wq9k8l47tRU=";
+    hash = "sha256-WQ1kH6+nq8LM5qPsmL/UxzGONUCW0lxt3YWC+u43o2E=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/rocm-modules/6/rocm-core/default.nix b/pkgs/development/rocm-modules/6/rocm-core/default.nix
index 20c05f40040e..20cdd04855ac 100644
--- a/pkgs/development/rocm-modules/6/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-core/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
index 450628316149..844713179e40 100644
--- a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
@@ -23,14 +23,14 @@
 # FIXME: Move to rocmPackages_common
 buildPythonPackage rec {
   pname = "rocm-docs-core";
-  version = "1.8.2";
+  version = "1.9.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-docs-core";
     rev = "v${version}";
-    hash = "sha256-BB3jXs6tf9PKGOl/hDnTR5jm6+TTWUp1GXbmDVelVfU=";
+    hash = "sha256-6tcDAsNEXqSA75GvIMs0SIfbPCALGTS9QCIMaYXkQqg=";
   };
 
   buildInputs = [ setuptools ];
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 5abceae8255f..6a2bf35850cf 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-runtime";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCR-Runtime";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-VRPwUWCnUunEADaCQIbYEDSbRNdK2e3Om/ee7Hsv3TY=";
+    hash = "sha256-wgm0yfdTehlJ4KnN6xI+TKj/G85Wa3tgnx/9leL3goo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
diff --git a/pkgs/development/rocm-modules/6/rocm-smi/default.nix b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
index 0bb8cc2a57cf..573314ff60b1 100644
--- a/pkgs/development/rocm-modules/6/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-smi/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
index 55382cd5f851..3acbfc574d89 100644
--- a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-thunk";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCT-Thunk-Interface";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-IGzBDTr3oh0qnj7i9Vz/ryFWDej6fmyW22fTuTbgyRI=";
+    hash = "sha256-oCLDpEez8EaR5hl5phAQ7DKVz1MQks3CUex8YBCxdfg=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocminfo/default.nix b/pkgs/development/rocm-modules/6/rocminfo/default.nix
index d502909df34d..185ac3f00a93 100644
--- a/pkgs/development/rocm-modules/6/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/6/rocminfo/default.nix
@@ -18,7 +18,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.2.2";
+  version = "6.2.4";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index 585214518c18..b798a75b94af 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -33,7 +33,7 @@ let
     else throw "Unsupported ROCm LLVM platform";
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocmlir${suffix}";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -45,7 +45,7 @@ in stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocMLIR";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-14J7yl9AIBbKD3GuA8VUvI/+Hf34cnAhwdS1iiLxoS8=";
+    hash = "sha256-AOJBYUU9lQ07RzV3AQJPXs8DNdp2zqiaPqs8JhuQzuk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocprim/default.nix b/pkgs/development/rocm-modules/6/rocprim/default.nix
index 27bed522278e..8c6d820f97d4 100644
--- a/pkgs/development/rocm-modules/6/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprim";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocPRIM";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-C9dON/LT8ItVqnbDzj3arD32jqMvVNaT01X7UuzOZm8=";
+    hash = "sha256-/FzjKL5iKMk9X9Tztcl5aqLCqBXzS6IzGyetSCJ9hkY=";
   };
 
   patches = [
diff --git a/pkgs/development/rocm-modules/6/rocprofiler/default.nix b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
index 0eb88fde2056..2e5eb679d9dc 100644
--- a/pkgs/development/rocm-modules/6/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
@@ -46,13 +46,13 @@ let
   };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocprofiler";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-DvBUa5dT1dAXIwRyAAa+qE+DoXnysn3pYvNqQiB4NjQ=";
+    hash = "sha256-oxJ5QtO3pjcretuSl/eeaBw7JR37Jdo9MEphnNh1laU=";
   };
 
   patches = [
diff --git a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
index 2d98b8d8ef57..16e931685ac2 100644
--- a/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/6/rocr-debug-agent/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocr_debug_agent";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-sUr+Q/QGKdXn46fAdakuxy8o94pZa3hmcX/1VKHv3k4=";
+    hash = "sha256-SeJIMOFz71N6AoWZpowmnhSZ532Ik7vT2HoGEGyY5lQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocrand/default.nix b/pkgs/development/rocm-modules/6/rocrand/default.nix
index 1e5a7b6dbce6..1f6488faacde 100644
--- a/pkgs/development/rocm-modules/6/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/6/rocrand/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocRAND";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-sbCaoYnSOhctUQDXeSEpNoIrGwAS5RkcWxW3YWw2hsk=";
+    hash = "sha256-4/VXVY8S4GLI9I77TngNHwSZRsDVfCy9BIDt5MC5qjw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index a1b9c64cb372..279738ba59fb 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsolver";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocSOLVER";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-fUjyrBZ8+JhsPZ6lOV+mR07P3+5bDH7HURuTJ7qNbmQ=";
+    hash = "sha256-JNmQ/txJJPw0A4GGBWooA04OEsKSoXp7yrrQ+iZC6Zc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocsparse/default.nix b/pkgs/development/rocm-modules/6/rocsparse/default.nix
index 42799043fb10..a0d0001cf716 100644
--- a/pkgs/development/rocm-modules/6/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsparse/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse";
-  version = "6.2.2";
+  version = "";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocSPARSE";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-udEgN+M36CojGa846uDGZ7+WIGguImRB++hdOcH4NOg=";
+    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/rocthrust/default.nix b/pkgs/development/rocm-modules/6/rocthrust/default.nix
index a59c85ee3cb4..c22d61181db5 100644
--- a/pkgs/development/rocm-modules/6/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/6/rocthrust/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
-  version = "6.2.2";
+  version = "";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rocThrust";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-vPU+S+1ItMPWiDOvmT9lvcw9D3xM7zZcerEo1cguAiE=";
+    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/rocm-modules/6/roctracer/default.nix b/pkgs/development/rocm-modules/6/roctracer/default.nix
index b6ba40db592e..aff0f32c28f1 100644
--- a/pkgs/development/rocm-modules/6/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/6/roctracer/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rocwmma/default.nix b/pkgs/development/rocm-modules/6/rocwmma/default.nix
index 93a72ccbafd4..e50e15b44a80 100644
--- a/pkgs/development/rocm-modules/6/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/6/rocwmma/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocwmma";
-  version = "6.2.2";
+  version = "6.2.4";
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/rpp/default.nix b/pkgs/development/rocm-modules/6/rpp/default.nix
index 538213180783..8613b5d9e946 100644
--- a/pkgs/development/rocm-modules/6/rpp/default.nix
+++ b/pkgs/development/rocm-modules/6/rpp/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     else "cpu"
   );
 
-  version = "6.2.2";
+  version = "6.2.4";
 
   src = fetchFromGitHub {
     owner = "ROCm";
diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index f0c3ec451a35..ef219b4444c3 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "tensile";
-  version = "6.2.2";
+  version = "6.2.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "Tensile";
     rev = "rocm-${version}";
-    hash = "sha256-tPfZ1kuRXaKRQfvI8qyNfS1JQx7DetQRSEe82u2Fq0s=";
+    hash = "sha256-Vq8+AYbWSRxsVJ+sRfC5RgVRHAAnuXJeys7vN7mKTdE=";
   };
 
   buildInputs = [ setuptools ];
