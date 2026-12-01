From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaidx: 0.9.2.3 -> 0.9.4
Date: Tue, 01 Dec 2026 11:47:42 +0000
Message-ID: <596070.patch.e5702889ece1@nixpkgs.nixlore.dev>
In-Reply-To: <596070@nixpkgs.nixlore.dev>
References: <596070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596070/commits/e5702889ece19a02f34df4bf047e2991018c76dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaidx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index 18f70d1fa2d2..f034d1a09dff 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaidx";
-  version = "0.9.2.3";
+  version = "0.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdshw5";
     repo = "pyfaidx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-36pW2oq2KOrKBw1kSDuZidW5+kt1W5kv13+wAh7z4J8=";
+    hash = "sha256-qj6Fcz8QNe2U8r6YULp6m8emUx05a8p6a9tIzD3g5Hc=";
   };
 
   build-system = [
