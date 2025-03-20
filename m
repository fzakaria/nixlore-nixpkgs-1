From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add @jhol as Docker tools owner
Date: Thu, 20 Mar 2025 18:05:03 +0000
Message-ID: <391621.patch.a34618952a66@nixpkgs.nixlore.dev>
In-Reply-To: <391621@nixpkgs.nixlore.dev>
References: <391621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391621/commits/a34618952a66f7e5c2e0f7eb06b9591d75b799c3
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index ace82519d0d1..d716cc51125a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -342,9 +342,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/php-packages.nix         @jtojnar @aanderse @drupol @globin @ma27 @talyz
 
 # Docker tools
-/pkgs/build-support/docker                   @roberth
-/nixos/tests/docker-tools*                   @roberth
-/doc/build-helpers/images/dockertools.section.md  @roberth
+/pkgs/build-support/docker                   @roberth @jhol
+/nixos/tests/docker-tools*                   @roberth @jhol
+/doc/build-helpers/images/dockertools.section.md  @roberth @jhol
 
 # Blockchains
 /pkgs/applications/blockchains  @mmahut @RaghavSood
