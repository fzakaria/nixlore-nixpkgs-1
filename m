From: "Bruno Rodrigues" <bruno.rodrigues@mesr.etat.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] rPackages.OpenRepGrid: fixed build
Date: Wed, 12 Jun 2024 21:26:21 +0000
Message-ID: <319388.patch.3fcfa7a8ea8c@nixpkgs.nixlore.dev>
In-Reply-To: <319388@nixpkgs.nixlore.dev>
References: <319388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319388/commits/3fcfa7a8ea8ce012d211dda1a10d9443c83e8590
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 80df4bbe8dd4..3faf20c76be9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -841,7 +841,6 @@ let
     "multibiplotGUI"
     "OligoSpecificitySystem"
     "onemap"
-    "OpenRepGrid"
     "paleoMAS"
     "pbatR"
     "PBSadmb"
