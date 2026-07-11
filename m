From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tt-perf-report: 1.2.4 -> 1.6.0
Date: Sat, 11 Jul 2026 01:08:48 +0000
Message-ID: <540567.patch.a101e126c30e@nixpkgs.nixlore.dev>
In-Reply-To: <540567@nixpkgs.nixlore.dev>
References: <540567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540567/commits/a101e126c30ec124abc12871dbe2817e4653a978
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tt-perf-report/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tt-perf-report/default.nix b/pkgs/development/python-modules/tt-perf-report/default.nix
index 1c770e3f1b55..1624a09f3b0f 100644
--- a/pkgs/development/python-modules/tt-perf-report/default.nix
+++ b/pkgs/development/python-modules/tt-perf-report/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tt-perf-report";
-  version = "1.2.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-perf-report";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cSlQ9Byv9LzKc4gS3QLeq3bHdmIVpl8AeK3Gh0mNDAQ=";
+    hash = "sha256-sX5I3/OiENo9WEHwL4Cdv+1TivsssO9jthFjcn5rveg=";
   };
 
   build-system = [
