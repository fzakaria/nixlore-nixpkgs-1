From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sm64ex: unstable-2022-12-19 -> 0-unstable-2024-07-04
Date: Sun, 15 Dec 2024 19:39:01 +0000
Message-ID: <365424.patch.ddde8c0f6887@nixpkgs.nixlore.dev>
In-Reply-To: <365424@nixpkgs.nixlore.dev>
References: <365424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365424/commits/ddde8c0f6887dd443945b250fe3a4e252ccf25fa
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sm64ex/sm64ex.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/sm64ex/sm64ex.nix b/pkgs/games/sm64ex/sm64ex.nix
index 89c2ca5821dd..8f86d46d71ea 100644
--- a/pkgs/games/sm64ex/sm64ex.nix
+++ b/pkgs/games/sm64ex/sm64ex.nix
@@ -2,13 +2,13 @@
 
 callPackage ./generic.nix {
   pname = "sm64ex";
-  version = "unstable-2022-12-19";
+  version = "0-unstable-2024-07-04";
 
   src = fetchFromGitHub {
     owner = "sm64pc";
     repo = "sm64ex";
-    rev = "afc7e8da695bdf1aea5400a0d5c8b188d16a2088";
-    sha256 = "sha256-TbA9yGPtP2uGsxN3eFaQwFeNjAjZ5hSk8Qmx1pRQxf8=";
+    rev = "20bb444562aa1dba79cf6adcb5da632ba580eec3";
+    sha256 = "sha256-nw+F0upTetLqib5r5QxmcOauSJccpTydV3soXz9CHLQ=";
   };
 
   extraMeta = {
