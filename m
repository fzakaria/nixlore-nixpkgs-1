From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] exploitdb: 2026-12-06 -> 2026-12-09
Date: Fri, 11 Dec 2026 15:52:30 +0000
Message-ID: <600860.patch.a515932aa001@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/a515932aa001fa50bef2a5e472a044a64cff2848
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-06...2026-12-09
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 4d1893348636..4b035f5ffe93 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-06";
+  version = "2026-12-09";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-17jQyZ+mZDlQ5LqVtmtpgou4Z6AuGx5LMsjPE0zFVHU=";
+    hash = "sha256-5otl+X1vp9BNZldHmTAATKdnqHDdOCUClR/RCnlnDFM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
