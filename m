From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{mlflow,mlflow-skinny,mlflow-tracing}: 3.18.0 -> 3.18.1
Date: Fri, 11 Dec 2026 18:30:00 +0000
Message-ID: <600950.patch.c5566907de3c@nixpkgs.nixlore.dev>
In-Reply-To: <600950@nixpkgs.nixlore.dev>
References: <600950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600950/commits/c5566907de3c6020af4ff8d880eca26f22f56250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mlflow/mlflow/releases/tag/v3.18.1

(cherry picked from commit 36066e1f387657fdf1850e06e1468ff736700cfc)
---
 pkgs/development/python-modules/mlflow-skinny/default.nix  | 2 +-
 pkgs/development/python-modules/mlflow-tracing/default.nix | 2 +-
 pkgs/development/python-modules/mlflow/default.nix         | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow-skinny/default.nix b/pkgs/development/python-modules/mlflow-skinny/default.nix
index 04a2b6699b76..a2682ac04de3 100644
--- a/pkgs/development/python-modules/mlflow-skinny/default.nix
+++ b/pkgs/development/python-modules/mlflow-skinny/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GSgyzG8V84Z103WjBqQV3hTxhkdkMpZLJ5yL2yDyvsc=";
+    hash = "sha256-Y2kMGtNwG3u1OxQ9JEPh46znq3hZ6kdpQwqzxVr8QbM=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
index c363a9f35376..b6540e20c3be 100644
--- a/pkgs/development/python-modules/mlflow-tracing/default.nix
+++ b/pkgs/development/python-modules/mlflow-tracing/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlflow";
     repo = "mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GSgyzG8V84Z103WjBqQV3hTxhkdkMpZLJ5yL2yDyvsc=";
+    hash = "sha256-Y2kMGtNwG3u1OxQ9JEPh46znq3hZ6kdpQwqzxVr8QbM=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index c125e6da3751..e77064c59777 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mlflow";
-  version = "3.18.0";
+  version = "3.18.1";
   format = "wheel";
 
   # We build from the PyPI wheel rather than fetchFromGitHub, because the mlflow-server
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-vn2Eug0LEjkvW1MmDNs+bXt+9LgMKdqQqJtaH223EC8=";
+    hash = "sha256-CbbBX08O7k4pPUK/5KPP5+aqPqMu5HS2JaXXZT/lDts=";
   };
 
   # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
