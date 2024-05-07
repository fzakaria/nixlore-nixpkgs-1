From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: unstable-2023-01-14 -> 0.6.0
Date: Tue, 07 May 2024 10:26:31 +0000
Message-ID: <309799.patch.4f9b93f7b25a@nixpkgs.nixlore.dev>
In-Reply-To: <309799@nixpkgs.nixlore.dev>
References: <309799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309799/commits/4f9b93f7b25a80bed2f815d48cfebd1b8642d4b5
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlange-42/git-graph/compare/9bd54eb0aed6f108364bce9ad0bdff12077038fc...0.6.0
---
 pkgs/applications/version-management/git-graph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-graph/default.nix b/pkgs/applications/version-management/git-graph/default.nix
index 016892892247..06b97aa2f88c 100644
--- a/pkgs/applications/version-management/git-graph/default.nix
+++ b/pkgs/applications/version-management/git-graph/default.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "git-graph";
-  version = "unstable-2023-01-14";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "mlange-42";
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-tMM/mpt9yzZYSpnOGBuGLM0XTJiiyChfUrERMuyn3mQ=";
   };
 
-  cargoHash = "sha256-ZLF/l2HnIbmkayWXhjYr01M6lGaGiK2UYyp654ncxgo=";
+  cargoHash = "sha256-NLFkjn/qCn+FetpbMiLpQhkzDEVIkKuPRhuFuT8AnNY=";
 
   meta = with lib; {
     description = "Command line tool to show clear git graphs arranged for your branching model";
