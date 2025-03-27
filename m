From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] electron: remove duplicate use_qt flag
Date: Thu, 27 Mar 2025 13:29:25 +0000
Message-ID: <393727.patch.e6a858ccf447@nixpkgs.nixlore.dev>
In-Reply-To: <393727@nixpkgs.nixlore.dev>
References: <393727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393727/commits/e6a858ccf44797be910cce2fb026c316a83ae1b5
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already set it in chromium/common.nix, see 062eb42eba19a38847f16cf52dd3477d8987e593.

(cherry picked from commit eb6616954503440616d75d435aa322ef8e6b8c78)
---
 pkgs/development/tools/electron/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index af0f5e780583..a86c5a32df00 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -198,7 +198,6 @@ in
     allow_runtime_configurable_key_storage = true;
     enable_cet_shadow_stack = false;
     is_cfi = false;
-    use_qt = false;
     v8_builtins_profiling_log_file = "";
     enable_dangling_raw_ptr_checks = false;
     dawn_use_built_dxc = false;
