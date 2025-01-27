From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lintrunner: Switch to fetchCargoVendor
Date: Mon, 27 Jan 2025 20:52:22 +0000
Message-ID: <377405.patch.c319c93dbd91@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/c319c93dbd91a13cca17ecd44c31e70523880431
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintrunner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
index 9e1f53ce1b36..3374b2c4e117 100644
--- a/pkgs/by-name/li/lintrunner/package.nix
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -19,9 +19,9 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-/kNySvqCwfWPRITJEZ+8akQa+ZW7gfo2aOGDyvsRs9E=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-dv/CznOB/VFx1PM+cYmdHuiK7d8z/HUQbDt5iy5LUTI=";
+    hash = "sha256-+ZuOWIbN5+ZfzpMu5AC449sXrC3ohw1+tNb681VgCww=";
   };
 
   # Adding maturninBuildHook will automatically build and install the executable
