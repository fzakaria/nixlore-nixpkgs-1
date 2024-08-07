From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chawan: 0-unstable-2024-07-14 -> 0-unstable-2024-08-03
Date: Wed, 07 Aug 2024 09:39:22 +0000
Message-ID: <332960.patch.b4b293ec6c61@nixpkgs.nixlore.dev>
In-Reply-To: <332960@nixpkgs.nixlore.dev>
References: <332960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332960/commits/b4b293ec6c61e846d69224ea0637411283e2ad39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chawan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index c2c81ba5cdcc..d4eb26d58750 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "chawan";
-  version = "0-unstable-2024-07-14";
+  version = "0-unstable-2024-08-03";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
-    rev = "0e3d67f31df2c2d53aa0e578439852731e5f5af9";
-    hash = "sha256-eVoZisQyaebWO58a0a0KR7fwsL1kTmPX1SayqdnmSuk=";
+    rev = "4c64687290c908cd791a058dede9bd4f2a1c7757";
+    hash = "sha256-o0GMRNl5GiW0cJdaQYsL2JVp0CPs5VxQF8s0XEh/f7o=";
     fetchSubmodules = true;
   };
 
