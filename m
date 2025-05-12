From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: remove ehmry
Date: Mon, 12 May 2025 22:01:21 +0000
Message-ID: <406593.patch.06308ec8d5ad@nixpkgs.nixlore.dev>
In-Reply-To: <406593@nixpkgs.nixlore.dev>
References: <406593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406593/commits/06308ec8d5ad9723dbe26d13e0eba1f94933dbbc
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User was banned [0], so do this to stop the CI from failing.

[0]: https://github.com/NixOS/moderation/commit/06298268253d22c7a4612c6d82c976fff699bddc

(cherry picked from commit 940c27de00491c11276347af1c8c09c276fafcb4)
---
 ci/OWNERS | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 5dcc5941eab5..980151acfe70 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -275,8 +275,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/modules/services/web-servers/nginx/ @raitobezarius
 
 # Dhall
-/pkgs/development/dhall-modules      @Gabriella439 @Profpatsch @ehmry
-/pkgs/development/interpreters/dhall @Gabriella439 @Profpatsch @ehmry
+/pkgs/development/dhall-modules      @Gabriella439 @Profpatsch
+/pkgs/development/interpreters/dhall @Gabriella439 @Profpatsch
 
 # Idris
 /pkgs/development/idris-modules @Infinisil
@@ -347,11 +347,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # Xfce
 /doc/hooks/xfce4-dev-tools.section.md @NixOS/xfce
 
-# nim
-/doc/languages-frameworks/nim.section.md  @ehmry
-/pkgs/build-support/build-nim-package.nix @ehmry
-/pkgs/top-level/nim-overrides.nix         @ehmry
-
 # terraform providers
 /pkgs/applications/networking/cluster/terraform-providers @zowoq
 
