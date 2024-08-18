From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] zig: improve shellcheck disable comments
Date: Sun, 18 Aug 2024 19:14:54 +0000
Message-ID: <335666.patch.e3191276d9e3@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666/commits/e3191276d9e36fbffafa2c969b36c1569245510c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/0.10/setup-hook.sh | 3 ++-
 pkgs/development/compilers/zig/0.11/setup-hook.sh | 3 ++-
 pkgs/development/compilers/zig/0.12/setup-hook.sh | 3 ++-
 pkgs/development/compilers/zig/0.13/setup-hook.sh | 3 ++-
 pkgs/development/compilers/zig/0.9/setup-hook.sh  | 3 ++-
 pkgs/development/compilers/zig/setup-hook.sh      | 3 ++-
 6 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/zig/0.10/setup-hook.sh b/pkgs/development/compilers/zig/0.10/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/0.10/setup-hook.sh
+++ b/pkgs/development/compilers/zig/0.10/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
diff --git a/pkgs/development/compilers/zig/0.11/setup-hook.sh b/pkgs/development/compilers/zig/0.11/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/0.11/setup-hook.sh
+++ b/pkgs/development/compilers/zig/0.11/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
diff --git a/pkgs/development/compilers/zig/0.12/setup-hook.sh b/pkgs/development/compilers/zig/0.12/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/0.12/setup-hook.sh
+++ b/pkgs/development/compilers/zig/0.12/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
diff --git a/pkgs/development/compilers/zig/0.13/setup-hook.sh b/pkgs/development/compilers/zig/0.13/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/0.13/setup-hook.sh
+++ b/pkgs/development/compilers/zig/0.13/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
diff --git a/pkgs/development/compilers/zig/0.9/setup-hook.sh b/pkgs/development/compilers/zig/0.9/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/0.9/setup-hook.sh
+++ b/pkgs/development/compilers/zig/0.9/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
index f9df7e6b558a..0053c5997da6 100644
--- a/pkgs/development/compilers/zig/setup-hook.sh
+++ b/pkgs/development/compilers/zig/setup-hook.sh
@@ -1,4 +1,4 @@
-# shellcheck shell=bash disable=SC2154,SC2086
+# shellcheck shell=bash
 
 # shellcheck disable=SC2034
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
@@ -53,6 +53,7 @@ function zigInstallPhase {
     runHook postInstall
 }
 
+# shellcheck disable=SC2154
 addEnvHooks "$targetOffset" zigSetGlobalCacheDir
 
 if [ -z "${dontUseZigBuild-}" ] && [ -z "${buildPhase-}" ]; then
