From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgf: remove outdated commentary
Date: Thu, 12 Sep 2024 16:40:44 +0000
Message-ID: <341412.patch.43cadda12716@nixpkgs.nixlore.dev>
In-Reply-To: <341412@nixpkgs.nixlore.dev>
References: <341412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341412/commits/43cadda12716901c378d05eafe017707da05e22f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50c62988dfe1..939b2fcaac21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5053,8 +5053,6 @@ with pkgs;
 
   mftrace = callPackage ../tools/typesetting/tex/mftrace { };
 
-  # Keep the old PGF since some documents don't render properly with
-  # the new one.
   pgf = pgf2;
 
   pplatex = callPackage ../tools/typesetting/tex/pplatex { };
