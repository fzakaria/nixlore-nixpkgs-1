From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rPackages.tipsae: fix build
Date: Sat, 01 Jun 2024 18:28:59 +0000
Message-ID: <316482.patch.70b4eb935b34@nixpkgs.nixlore.dev>
In-Reply-To: <316482@nixpkgs.nixlore.dev>
References: <316482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316482/commits/70b4eb935b34fb9d328450a87da8420558b54ae1
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6e9ce6ed2698..82f5b99de044 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -311,6 +311,7 @@ let
     gastempt = [ self.rstantools ];
     interactiveDisplay = [ self.BiocManager ];
     disbayes = [ self.rstantools ];
+    tipsae = [ self.rstantools ];
   };
 
   packagesWithNativeBuildInputs = {
