From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perkeep: add gador as co-maintainer
Date: Fri, 29 Nov 2024 17:50:53 +0000
Message-ID: <360175.patch.c588c3474eb3@nixpkgs.nixlore.dev>
In-Reply-To: <360175@nixpkgs.nixlore.dev>
References: <360175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360175/commits/c588c3474eb346c2aa7514923491c69b8700b965
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pe/perkeep/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perkeep/package.nix b/pkgs/by-name/pe/perkeep/package.nix
index 1efcd169345a..6cc502dc991b 100644
--- a/pkgs/by-name/pe/perkeep/package.nix
+++ b/pkgs/by-name/pe/perkeep/package.nix
@@ -37,6 +37,9 @@ buildGoModule {
     description = "Way of storing, syncing, sharing, modelling and backing up content (née Camlistore)";
     homepage = "https://perkeep.org";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kalbasit ];
+    maintainers = with lib.maintainers; [
+      kalbasit
+      gador
+    ];
   };
 }
