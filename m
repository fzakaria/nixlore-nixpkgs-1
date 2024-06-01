From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rPackages.disbayes: fix build
Date: Sat, 01 Jun 2024 18:28:58 +0000
Message-ID: <316482.patch.897f0a56c647@nixpkgs.nixlore.dev>
In-Reply-To: <316482@nixpkgs.nixlore.dev>
References: <316482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316482/commits/897f0a56c647dbb2f3e2b0d64a86134dab94a6ed
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2433839ce5d7..6e9ce6ed2698 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -310,6 +310,7 @@ let
     rmsb = [ self.rstantools ];
     gastempt = [ self.rstantools ];
     interactiveDisplay = [ self.BiocManager ];
+    disbayes = [ self.rstantools ];
   };
 
   packagesWithNativeBuildInputs = {
