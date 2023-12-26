From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove adisbladis from podman
Date: Tue, 26 Dec 2023 13:14:33 +0000
Message-ID: <276915.patch.ced1438d5bee@nixpkgs.nixlore.dev>
In-Reply-To: <276915@nixpkgs.nixlore.dev>
References: <276915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276915/commits/ced1438d5beebeeb2649978118e2b4f4e3c7c5f5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS        | 7 -------
 maintainers/team-list.nix | 1 -
 2 files changed, 8 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 53bdca8dfbfd..8c25c757fca3 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -268,13 +268,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/development/php-packages                    @aanderse @drupol @etu @globin @ma27 @talyz
 /pkgs/top-level/php-packages.nix         @jtojnar @aanderse @drupol @etu @globin @ma27 @talyz
 
-# Podman, CRI-O modules and related
-/nixos/modules/virtualisation/containers.nix @adisbladis
-/nixos/modules/virtualisation/cri-o.nix      @adisbladis
-/nixos/modules/virtualisation/podman         @adisbladis
-/nixos/tests/cri-o.nix                       @adisbladis
-/nixos/tests/podman                          @adisbladis
-
 # Docker tools
 /pkgs/build-support/docker                   @roberth
 /nixos/tests/docker-tools*                   @roberth
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c80055f254fe..6bf83c6907d0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -767,7 +767,6 @@ with lib.maintainers; {
 
   podman = {
     members = [
-      adisbladis
       saschagrunert
       vdemeester
     ];
