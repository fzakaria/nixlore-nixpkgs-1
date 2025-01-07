From: "Gene Liverman" <gene.liverman@ltnglobal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 24.11.4 -> 24.18.0
Date: Tue, 07 Jan 2025 16:52:56 +0000
Message-ID: <371853.patch.2ecdbd42f02e@nixpkgs.nixlore.dev>
In-Reply-To: <371853@nixpkgs.nixlore.dev>
References: <371853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371853/commits/2ecdbd42f02e6e067a09c28e0da7f0668540829d
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JanDeDobbeleer/oh-my-posh/compare/v24.11.4...v24.18.0

Updated via `nix-shell maintainers/scripts/update.nix --argstr package
oh-my-posh`
---
 pkgs/by-name/oh/oh-my-posh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 88f3bd6100ac..36014d659dc5 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "oh-my-posh";
-  version = "24.11.4";
+  version = "24.18.0";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-hb5XgwBg9llX/PDX8A8hL5fJbG03nTjrvEd252k2Il0=";
+    hash = "sha256-mIDU7N2saEnMgAMMtbyBPLp8Y03bFwokt7qRqUHbCPs=";
   };
 
   vendorHash = "sha256-bOjIwBPxu/BfRaAcZTXf4xCGvVXnumb2++JZTx7ZG1s=";
