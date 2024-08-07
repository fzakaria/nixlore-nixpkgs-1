From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uhdm: 1.83 -> 1.84
Date: Wed, 07 Aug 2024 09:47:04 +0000
Message-ID: <332963.patch.92f8b54e3ea1@nixpkgs.nixlore.dev>
In-Reply-To: <332963@nixpkgs.nixlore.dev>
References: <332963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332963/commits/92f8b54e3ea1bb48d9c9a4ae63b824181bb3fb22
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/uhdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
index 72b55ffbcd7a..2eba748a3937 100644
--- a/pkgs/applications/science/logic/uhdm/default.nix
+++ b/pkgs/applications/science/logic/uhdm/default.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "UHDM";
   # When updating this package, also consider updating science/logic/surelog
-  version = "1.83";
+  version = "1.84";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "UHDM";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-va8qAzsg589C6rLmG1uIMDr4X30qpBgRO1ZVKdEs5ok=";
+    hash = "sha256-Xsy+5DkKuVffGvZku5v3LPFECVqPpsPtrRtW7x03IBo=";
     fetchSubmodules = false;  # we use all dependencies from nix
   };
 
