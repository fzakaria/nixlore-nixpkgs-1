From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vintagestory: set `meta.mainProgram`
Date: Tue, 01 Jul 2025 09:08:09 +0000
Message-ID: <421434.patch.77dc8485473b@nixpkgs.nixlore.dev>
In-Reply-To: <421434@nixpkgs.nixlore.dev>
References: <421434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421434/commits/77dc8485473b886ad49167c6fab9d0fdc77ffa74
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a07a1cd92afe76a59e2e98f7c8b5c85ecb11c87)
---
 pkgs/by-name/vi/vintagestory/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 49178fa33008..3e2ad5e408e8 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -103,5 +103,6 @@ stdenv.mkDerivation rec {
       gigglesquid
       niraethm
     ];
+    mainProgram = "vintagestory";
   };
 }
