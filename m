From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] fish: add sigmasquadron as co-maintainer
Date: Wed, 13 Nov 2024 16:42:45 +0000
Message-ID: <355700.patch.d4f3fe7de3c0@nixpkgs.nixlore.dev>
In-Reply-To: <355700@nixpkgs.nixlore.dev>
References: <355700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355700/commits/d4f3fe7de3c08389160b9ed1c3b057b959d20fe3
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/programs/fish.nix | 2 +-
 pkgs/shells/fish/default.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index ef31a404bcb8..4d1eb6c36d99 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -313,5 +313,5 @@ in
     '';
 
   };
-
+  meta.maintainers = with lib.maintainers; [ sigmasquadron ];
 }
diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 75353691a663..16462ba09f6e 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -315,7 +315,7 @@ let
       changelog = "https://github.com/fish-shell/fish-shell/releases/tag/${version}";
       license = licenses.gpl2Only;
       platforms = platforms.unix;
-      maintainers = with maintainers; [ adamcstephens cole-h winter ];
+      maintainers = with maintainers; [ adamcstephens cole-h winter sigmasquadron ];
       mainProgram = "fish";
     };
 
