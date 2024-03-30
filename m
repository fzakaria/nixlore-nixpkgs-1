From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.spectralGraphTopology: fixed build
Date: Sat, 30 Mar 2024 11:09:39 +0000
Message-ID: <300208.patch.b8cbb8bc4768@nixpkgs.nixlore.dev>
In-Reply-To: <300208@nixpkgs.nixlore.dev>
References: <300208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300208/commits/b8cbb8bc47682fa1c0842e8f53d74befc60b37b3
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 72722d7e9e10..f30603539147 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -304,6 +304,7 @@ let
   };
 
   packagesWithRDepends = {
+    spectralGraphTopology = [ self.CVXR ];
     FactoMineR = [ self.car ];
     pander = [ self.codetools ];
   };
