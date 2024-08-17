From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: fix forgejo path after refactor
Date: Sat, 17 Aug 2024 19:09:29 +0000
Message-ID: <335441.patch.aab0392f3298@nixpkgs.nixlore.dev>
In-Reply-To: <335441@nixpkgs.nixlore.dev>
References: <335441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335441/commits/aab0392f32982949216071f50dc86110ac20a864
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: f3bffa8c625eb80df4fe6a1b581e18cb10ee0de1, a2e9da2c405863b7e6553591c13310281cde300c
---
 .github/CODEOWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 5122e40e62e6..cdd92f530988 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -325,7 +325,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 
 # Forgejo
 nixos/modules/services/misc/forgejo.nix @adamcstephens @bendlas @emilylange
-pkgs/by-name/fo/forgejo/package.nix     @adamcstephens @bendlas @emilylange
+pkgs/by-name/fo/forgejo/                @adamcstephens @bendlas @emilylange
 
 # Dotnet
 /pkgs/build-support/dotnet                  @corngood
