From: "Rutherther" <rutherther@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-meta: drop maintainership Rutherther
Date: Sun, 06 Oct 2024 18:35:35 +0000
Message-ID: <346916.patch.379ca4e67fd3@nixpkgs.nixlore.dev>
In-Reply-To: <346916@nixpkgs.nixlore.dev>
References: <346916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346916/commits/379ca4e67fd34ec157ab1b4bf79aa489d934cb09
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-meta.nix | 2 +-
 pkgs/by-name/ma/mautrix-meta/package.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
index f0905c3af129..47ce9e122bf5 100644
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ b/nixos/modules/services/matrix/mautrix-meta.nix
@@ -558,5 +558,5 @@ in {
     }
   ];
 
-  meta.maintainers = with lib.maintainers; [ rutherther ];
+  meta.maintainers = with lib.maintainers; [ ];
 }
diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index c86c815e5d8c..25ee91c7db4c 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
     homepage = "https://github.com/mautrix/meta";
     description = "Matrix <-> Facebook and Matrix <-> Instagram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ rutherther eyjhb ];
+    maintainers = with lib.maintainers; [ eyjhb ];
     mainProgram = "mautrix-meta";
   };
 }
