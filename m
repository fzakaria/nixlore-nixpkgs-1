From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rPackages.TriDimRegression: fix build
Date: Sat, 01 Jun 2024 18:29:00 +0000
Message-ID: <316482.patch.eadd62c2c78b@nixpkgs.nixlore.dev>
In-Reply-To: <316482@nixpkgs.nixlore.dev>
References: <316482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316482/commits/eadd62c2c78b85b83224d5ae2e23f80f31c71431
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 82f5b99de044..2b2cacb6ff15 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -312,6 +312,7 @@ let
     interactiveDisplay = [ self.BiocManager ];
     disbayes = [ self.rstantools ];
     tipsae = [ self.rstantools ];
+    TriDimRegression = [ self.rstantools ];
   };
 
   packagesWithNativeBuildInputs = {
