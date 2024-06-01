From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rPackages.bbmix: fix build
Date: Sat, 01 Jun 2024 18:29:01 +0000
Message-ID: <316482.patch.8fb0719b10cd@nixpkgs.nixlore.dev>
In-Reply-To: <316482@nixpkgs.nixlore.dev>
References: <316482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316482/commits/8fb0719b10cdddc7fa23a8b910d88be3f24bb5c0
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2b2cacb6ff15..2d81e03cb736 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -313,6 +313,7 @@ let
     disbayes = [ self.rstantools ];
     tipsae = [ self.rstantools ];
     TriDimRegression = [ self.rstantools ];
+    bbmix = [ self.rstantools ];
   };
 
   packagesWithNativeBuildInputs = {
