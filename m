From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/haskell: add wolfgangwalther
Date: Sun, 20 Apr 2025 09:37:27 +0000
Message-ID: <400304.patch.de0b31cc84da@nixpkgs.nixlore.dev>
In-Reply-To: <400304@nixpkgs.nixlore.dev>
References: <400304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400304/commits/de0b31cc84daed88a2cb7efc27740b6d8feca831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                 | 14 +++++++-------
 maintainers/team-list.nix |  1 +
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 74309937538a..3ea1acac95ac 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -172,13 +172,13 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /pkgs/top-level/release-python.nix                      @natsukium
 
 # Haskell
-/doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn
-/maintainers/scripts/haskell                  @sternenseemann @maralorn
-/pkgs/development/compilers/ghc               @sternenseemann @maralorn
-/pkgs/development/haskell-modules             @sternenseemann @maralorn
-/pkgs/test/haskell                            @sternenseemann @maralorn
-/pkgs/top-level/release-haskell.nix           @sternenseemann @maralorn
-/pkgs/top-level/haskell-packages.nix          @sternenseemann @maralorn
+/doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther
+/maintainers/scripts/haskell                  @sternenseemann @maralorn @wolfgangwalther
+/pkgs/development/compilers/ghc               @sternenseemann @maralorn @wolfgangwalther
+/pkgs/development/haskell-modules             @sternenseemann @maralorn @wolfgangwalther
+/pkgs/test/haskell                            @sternenseemann @maralorn @wolfgangwalther
+/pkgs/top-level/release-haskell.nix           @sternenseemann @maralorn @wolfgangwalther
+/pkgs/top-level/haskell-packages.nix          @sternenseemann @maralorn @wolfgangwalther
 
 # Perl
 /pkgs/development/interpreters/perl @stigtsp @zakame @marcusramberg
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e589432b4963..c35493850e35 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -526,6 +526,7 @@ with lib.maintainers;
       cdepillabout
       maralorn
       sternenseemann
+      wolfgangwalther
     ];
     githubTeams = [ "haskell" ];
     scope = "Maintain Haskell packages and infrastructure.";
