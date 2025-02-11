From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell-modules/HACKING: drop note about deleting haskell-updates
Date: Tue, 11 Feb 2025 20:53:23 +0000
Message-ID: <381275.patch.6c0810d97fb9@nixpkgs.nixlore.dev>
In-Reply-To: <381275@nixpkgs.nixlore.dev>
References: <381275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381275/commits/6c0810d97fb908bb0a50c69b56b1597f7542df47
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be possible anymore thanks to branch protection.
---
 pkgs/development/haskell-modules/HACKING.md | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 10ece9b484f6..bee6c3e8cc19 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -192,10 +192,6 @@ Before doing this, make sure of the following:
         If `maintained` packages are failing on Darwin, it is helpful to
         mark them as broken on that platform.
 
-When you've double-checked these points, go ahead and merge the `haskell-updates` PR.
-After merging, **make sure not to delete the `haskell-updates` branch**, since it
-causes all currently open Haskell-related pull-requests to be automatically closed on GitHub.
-
 ## Script for Merging `haskell-updates` and Opening a New PR
 
 There is a script that automates merging the current `haskell-updates` PR and
