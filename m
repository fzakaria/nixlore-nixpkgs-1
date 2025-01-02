From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: add mainProgram
Date: Thu, 02 Jan 2025 10:41:37 +0000
Message-ID: <370179.patch.fb6bdb412926@nixpkgs.nixlore.dev>
In-Reply-To: <370179@nixpkgs.nixlore.dev>
References: <370179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370179/commits/fb6bdb41292630157cc8786ee118af734497b6c6
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/evcxr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index 8625eab28aca..d4520719a7e8 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -73,5 +73,6 @@ rustPlatform.buildRustPackage rec {
       protoben
       ma27
     ];
+    mainProgram = "evcxr";
   };
 }
