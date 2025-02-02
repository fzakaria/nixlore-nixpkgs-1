From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uhdm: 1.84-unstable-2024-10-06 -> 1.84-unstable-2024-11-12
Date: Sun, 02 Feb 2025 21:33:21 +0000
Message-ID: <378939.patch.780495a57968@nixpkgs.nixlore.dev>
In-Reply-To: <378939@nixpkgs.nixlore.dev>
References: <378939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378939/commits/780495a579688723dcf5e9b8074bfc163a3c7df9
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhdm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhdm/package.nix b/pkgs/by-name/uh/uhdm/package.nix
index 2bb3722cb266..ea59cedf155c 100644
--- a/pkgs/by-name/uh/uhdm/package.nix
+++ b/pkgs/by-name/uh/uhdm/package.nix
@@ -11,14 +11,14 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "UHDM";
   # When updating this package, also consider updating science/logic/surelog
-  version = "1.84-unstable-2024-10-06";
+  version = "1.84-unstable-2024-11-12";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     # After we're back on a stable tag, use v${finalAttrs.version}
-    rev = "857f68de3ce5b6f919f3a0f489c93072751b1578";
-    hash = "sha256-qHcRncsvMiSJji+JLOlfQ87+pfKg+zvlqMTXKpImvTM=";
+    rev = "7d90dd0e68759775d0c86885d991925096b5b496";
+    hash = "sha256-msdtBAlOXwYJd0HhWmVo8oMJ6h8OUmy0ILxV1MV52PE=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
