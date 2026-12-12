From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove leleuvilela
Date: Sat, 12 Dec 2026 19:01:51 +0000
Message-ID: <601476.patch.579c32965022@nixpkgs.nixlore.dev>
In-Reply-To: <601476@nixpkgs.nixlore.dev>
References: <601476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601476/commits/579c32965022d126777b2e34ce9b8fde26648312
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.

(cherry picked from commit e5bd94a27d7fd8b07e350a4eea3b7876921a9af3)
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a6235f7837ac..584dd1d1457f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15462,12 +15462,6 @@
     githubId = 567634;
     name = "Daniel Kuehn";
   };
-  leleuvilela = {
-    email = "viniciusvilela19@gmail.com";
-    github = "leleuvilela";
-    githubId = 19839085;
-    name = "Vinicius Vilela";
-  };
   lelgenio = {
     email = "lelgenio@lelgenio.com";
     github = "lelgenio";
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 9633e1792917..245a1ed8045f 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -350,7 +350,6 @@ let
       cholli
       ulrikstrid
       maeve-oake
-      leleuvilela
       jonhermansen
       iedame
     ];
