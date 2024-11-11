From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: remove ckiee
Date: Mon, 11 Nov 2024 02:26:17 +0000
Message-ID: <355113.patch.170a7d435264@nixpkgs.nixlore.dev>
In-Reply-To: <355113@nixpkgs.nixlore.dev>
References: <355113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355113/commits/170a7d43526426e52e4a93a6f30aa8687b112858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're not part of the NixOS org anymore after they're removed themselves in
https://github.com/NixOS/nixpkgs/pull/323895. This makes CI fail on 24.05 now
though.
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index b90b8b7699b3..dab9a87069f1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -57,7 +57,7 @@
 /pkgs/build-support/setup-hooks/auto-patchelf.py @layus
 /pkgs/pkgs-lib                                   @infinisil
 ## Format generators/serializers
-/pkgs/pkgs-lib/formats/libconfig                 @ckiee @h7x4
+/pkgs/pkgs-lib/formats/libconfig                 @h7x4
 /pkgs/pkgs-lib/formats/hocon                     @h7x4
 
 # pkgs/by-name
