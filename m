From: "nulladmin1" <shrey.deogade@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add more relevant stuff in meta
Date: Wed, 08 Jan 2025 03:25:23 +0000
Message-ID: <372015.patch.5f4483204bf9@nixpkgs.nixlore.dev>
In-Reply-To: <372015@nixpkgs.nixlore.dev>
References: <372015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372015/commits/5f4483204bf96444e3005d8d55fe310164a66f54
X-GitHub-Login: nulladmin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ingrid-core/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/ingrid-core/package.nix b/pkgs/by-name/in/ingrid-core/package.nix
index bb6db0f61ee8..1de8906182a8 100644
--- a/pkgs/by-name/in/ingrid-core/package.nix
+++ b/pkgs/by-name/in/ingrid-core/package.nix
@@ -16,5 +16,8 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Crossword-generating library and CLI tool";
     homepage = "https://ingrid.cx";
+    mainProgram = "ingrid_core";
+    maintainers = with maintainers; [nulladmin1];
+    license = licenses.mit;
   };
 }
