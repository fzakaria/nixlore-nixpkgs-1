From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pairdrop: 1.7.6 -> 1.10.10
Date: Sat, 20 Jan 2024 02:16:57 +0000
Message-ID: <282200.patch.9b7b04dc9296@nixpkgs.nixlore.dev>
In-Reply-To: <282200@nixpkgs.nixlore.dev>
References: <282200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282200/commits/9b7b04dc9296be6e285d4f9b5d4585496612918b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pairdrop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pairdrop/default.nix b/pkgs/applications/misc/pairdrop/default.nix
index f5ffafdb8015..91e843979fb3 100644
--- a/pkgs/applications/misc/pairdrop/default.nix
+++ b/pkgs/applications/misc/pairdrop/default.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "pairdrop";
-  version = "1.7.6";
+  version = "1.10.10";
 
   src = fetchFromGitHub {
     owner = "schlagmichdoch";
     repo = "PairDrop";
     rev = "v${version}";
-    hash = "sha256-AOFATOCLf2KigeqoUzIfNngyeDesNrThRzxFvqtsXBs=";
+    hash = "sha256-urkCLZ6Vwje/F9f+QZswFigzYYVUkG5I4UmO1FmBaU0=";
   };
 
-  npmDepsHash = "sha256-3nKjmC5eizoV/mrKDBhsSlVQxEHyIsWR6KHFwZhBugI=";
+  npmDepsHash = "sha256-n19pqG8gHRaFH3GnKfyhqq7U1EdQUlzxeXrrQY8Fkf0=";
 
   dontNpmBuild = true;
 
