From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] teleport_17: 17.2.9 -> 17.3.3
Date: Sun, 06 Apr 2025 15:57:08 +0000
Message-ID: <396588.patch.2a598f261f2a@nixpkgs.nixlore.dev>
In-Reply-To: <396588@nixpkgs.nixlore.dev>
References: <396588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396588/commits/2a598f261f2a23d5d7d9befe3fd3ef3e61945589
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gravitational/teleport/releases/tag/v17.3.0
Changelog: https://github.com/gravitational/teleport/releases/tag/v17.3.1
Changelog: https://github.com/gravitational/teleport/releases/tag/v17.3.2
Changelog: https://github.com/gravitational/teleport/releases/tag/v17.3.3
Diff: https://github.com/gravitational/teleport/compare/v17.2.9..v17.3.3
(cherry picked from commit 830a5fde49bdca9113752952671e037fb3df2dbe)
---
 pkgs/servers/teleport/17/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/teleport/17/default.nix b/pkgs/servers/teleport/17/default.nix
index e35240ef82a3..20c78bf0dead 100644
--- a/pkgs/servers/teleport/17/default.nix
+++ b/pkgs/servers/teleport/17/default.nix
@@ -2,10 +2,10 @@
 import ../generic.nix (
   args
   // {
-    version = "17.2.9";
-    hash = "sha256-4NOPNw5Hpb2V/M7y+tycCAdNPa/iKKoRdDO1kB3kkjo=";
-    vendorHash = "sha256-+nmkpUz1gT6qWNz9t2H1Txx1hl+37zXve9G45hEZMDU=";
-    pnpmHash = "sha256-6ziUPx5sNoMUe3fmzsPwddzNdL9Up6JlBkvq2lE6o5I=";
+    version = "17.3.3";
+    hash = "sha256-COvVkZN0ekuFEeCmFChHRiGS6ILtYAG4VM98DOKnnFc=";
+    vendorHash = "sha256-JO7wDDQLK9NE8OZla0VT/EKMV6YvdImoJWZPten42Z8=";
+    pnpmHash = "sha256-74hX508HQDEx6iWe1LHALBL8xwwgeDXGHog5RHFBud8=";
     cargoHash = "sha256-FiPfeDnb/FTemE1ZO2Ydg2KUjNmw7U3SCNu6cOqalOM=";
   }
 )
