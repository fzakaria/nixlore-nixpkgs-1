From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rmsb: fixed build
Date: Fri, 29 Mar 2024 11:48:34 +0000
Message-ID: <299975.patch.f650c2c07817@nixpkgs.nixlore.dev>
In-Reply-To: <299975@nixpkgs.nixlore.dev>
References: <299975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299975/commits/f650c2c0781716d97e5dff94b42d6c609ab19aa6
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d96e323a7cdb..24b5bef5b192 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -306,6 +306,7 @@ let
   packagesWithRDepends = {
     FactoMineR = [ self.car ];
     pander = [ self.codetools ];
+    rmsb = [ self.rstantools ];
   };
 
   packagesWithNativeBuildInputs = {
