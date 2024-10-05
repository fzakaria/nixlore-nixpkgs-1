From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/81] haskellPackages.cloudy: add myself as maintainer
Date: Sat, 05 Oct 2024 19:49:52 +0000
Message-ID: <346720.patch.4bd389541ef5@nixpkgs.nixlore.dev>
In-Reply-To: <346720@nixpkgs.nixlore.dev>
References: <346720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346720/commits/4bd389541ef50a26a7ae54d137e3a99b5f33c101
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 15bb0c421782..e2747bd701fc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -207,6 +207,7 @@ package-maintainers:
   bdesham:
     - pinboard-notes-backup
   cdepillabout:
+    - cloudy
     - password
     - password-instances
     - pretty-simple
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9dfd9f18197a..671688ca80da 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -68350,6 +68350,7 @@ self: {
        description = "CLI tool to easily spin up and control compute instances in various cloud environments";
        license = lib.licenses.bsd3;
        mainProgram = "cloudy";
+       maintainers = [ lib.maintainers.cdepillabout ];
      }) {};
 
   "cloudyfs" = callPackage
