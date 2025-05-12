From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: remove ehmry
Date: Mon, 12 May 2025 21:48:22 +0000
Message-ID: <406586.patch.940c27de0049@nixpkgs.nixlore.dev>
In-Reply-To: <406586@nixpkgs.nixlore.dev>
References: <406586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406586/commits/940c27de00491c11276347af1c8c09c276fafcb4
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User was banned [0], so do this to stop the CI from failing.

[0]: https://github.com/NixOS/moderation/commit/06298268253d22c7a4612c6d82c976fff699bddc
---
 ci/OWNERS | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 0c8b566796fc..85882a2a8fc6 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -304,8 +304,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/build-support/dlang @jtbx @TomaSajt
 
 # Dhall
-/pkgs/development/dhall-modules      @Gabriella439 @Profpatsch @ehmry
-/pkgs/development/interpreters/dhall @Gabriella439 @Profpatsch @ehmry
+/pkgs/development/dhall-modules      @Gabriella439 @Profpatsch
+/pkgs/development/interpreters/dhall @Gabriella439 @Profpatsch
 
 # Idris
 /pkgs/development/idris-modules @Infinisil
@@ -379,12 +379,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # Xfce
 /doc/hooks/xfce4-dev-tools.section.md @NixOS/xfce
 
-# nim
-/doc/languages-frameworks/nim.section.md  @ehmry
-/pkgs/build-support/build-nim-package.nix @ehmry
-/pkgs/build-support/build-nim-sbom.nix    @ehmry
-/pkgs/top-level/nim-overrides.nix         @ehmry
-
 # terraform providers
 /pkgs/applications/networking/cluster/terraform-providers @zowoq
 
