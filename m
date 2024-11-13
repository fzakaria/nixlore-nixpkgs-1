From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] cryfs: add sigmasquadron as co-maintainer
Date: Wed, 13 Nov 2024 16:42:35 +0000
Message-ID: <355700.patch.8050a6bbc393@nixpkgs.nixlore.dev>
In-Reply-To: <355700@nixpkgs.nixlore.dev>
References: <355700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355700/commits/8050a6bbc3939540a2cdc36be983c87cade3bdec
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/cr/cryfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
index 52444e56cb05..6d64973e8ceb 100644
--- a/pkgs/by-name/cr/cryfs/package.nix
+++ b/pkgs/by-name/cr/cryfs/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://www.cryfs.org/";
     changelog   = "https://github.com/cryfs/cryfs/raw/${version}/ChangeLog.txt";
     license     = licenses.lgpl3Only;
-    maintainers = with maintainers; [ peterhoeg c0bw3b ];
+    maintainers = with maintainers; [ peterhoeg c0bw3b sigmasquadron ];
     platforms   = platforms.unix;
   };
 }
