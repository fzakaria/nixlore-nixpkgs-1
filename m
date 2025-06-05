From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endgame-singularity: 1.00-unstable-2025-03-18 -> 1.1
Date: Thu, 05 Jun 2025 12:27:04 +0000
Message-ID: <414223.patch.2cd7118c0740@nixpkgs.nixlore.dev>
In-Reply-To: <414223@nixpkgs.nixlore.dev>
References: <414223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414223/commits/2cd7118c0740cf328f87ae5c9dd60c5e35c916ea
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/singularity/singularity/compare/8bbc2322ad1a0e83f78f5af731dfa97b6bd63f9c...8bbc2322ad1a0e83f78f5af731dfa97b6bd63f9c
---
 pkgs/by-name/en/endgame-singularity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 6712437c60be..6bc2829622be 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "endgame-singularity";
-  version = "1.00-unstable-2025-03-18";
+  version = "1.1";
 
   main_src = fetchFromGitHub {
     owner = "singularity";
