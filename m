From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nextcloud29: 29.0.8 -> 29.0.9
Date: Mon, 11 Nov 2024 21:14:27 +0000
Message-ID: <355280.patch.f0b4fb65386f@nixpkgs.nixlore.dev>
In-Reply-To: <355280@nixpkgs.nixlore.dev>
References: <355280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355280/commits/f0b4fb65386f3d86869f97b668e6826dfd8839a7
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v29.0.9
(cherry picked from commit a8eba43f1103efeac998dcbd790cd921900d2053)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0766d4267088..93f5419776cd 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -57,8 +57,8 @@ in {
   };
 
   nextcloud29 = generic {
-    version = "29.0.8";
-    hash = "sha256-CrVLUX92zSbyvTi2/hhLn7rtMvc0JGxYwaz4NHPApLk=";
+    version = "29.0.9";
+    hash = "sha256-8U6PSXxtaysNpc0K0RbwyZ9yDE6wXmRDL72G4Jz7QUE=";
     packages = nextcloud29Packages;
   };
 
