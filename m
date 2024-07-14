From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] tika: fix typo
Date: Sun, 14 Jul 2024 20:48:10 +0000
Message-ID: <327204.patch.cdb2f606bd70@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/cdb2f606bd70ef36d56c2a37e189f76b22c47d43
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tika/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 932cb99a945f..f702d27fa3d4 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -45,7 +45,7 @@ maven'.buildMavenPackage rec {
   mvnHash = if mvnDepsHash != null then mvnDepsHash else knownMvnDepsHash;
 
   mvnParameters = toString [
-    "-DskipTests=true" # skip tests (out of memory execptions)
+    "-DskipTests=true" # skip tests (out of memory exceptions)
     "-Dossindex.skip" # skip dependency with vulnerability (recommended by upstream)
   ];
 
