From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add myself to `lib/licenses.nix`
Date: Sat, 24 May 2025 11:14:06 +0000
Message-ID: <410489.patch.2b837105040d@nixpkgs.nixlore.dev>
In-Reply-To: <410489@nixpkgs.nixlore.dev>
References: <410489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410489/commits/2b837105040d57ce2f8d5a46e7d75b848c301f2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As one of the resident Nixpkgs licensing pedants and reviewer of
several recent changes to this file I think it makes sense to make
the de facto the de jure.

(cherry picked from commit 856cb3108ac6fbf9a833c23e745dd2af868f869d)
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index fd9f56a720a8..712d9b8b091c 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -241,7 +241,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/jetbrains @edwtjo @leona-ya @theCapypara
 
 # Licenses
-/lib/licenses.nix @alyssais
+/lib/licenses.nix @alyssais @emilazy
 
 # Qt
 /pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000 @ttuegel
