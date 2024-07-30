From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams: remove AndersonTorres from zig.members
Date: Tue, 30 Jul 2024 11:08:12 +0000
Message-ID: <331064.patch.939b79dd3519@nixpkgs.nixlore.dev>
In-Reply-To: <331064@nixpkgs.nixlore.dev>
References: <331064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331064/commits/939b79dd3519368b0c10a5b504c4b6b8c3bd8c9c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping this will become an unsurmountable nightmare for me in the future.
---
 maintainers/team-list.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8ce7e4273feb..7ed03296204c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1019,10 +1019,7 @@ with lib.maintainers;
   };
 
   zig = {
-    members = [
-      AndersonTorres
-      figsoda
-    ];
+    members = [ figsoda ];
     scope = "Maintain the Zig compiler toolchain and nixpkgs integration.";
     shortName = "Zig";
     enableFeatureFreezePing = true;
