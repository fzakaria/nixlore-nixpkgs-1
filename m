From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovi-tool: point changelog to concrete release
Date: Sat, 15 Mar 2025 17:43:27 +0000
Message-ID: <390191.patch.78ce7b6d17dc@nixpkgs.nixlore.dev>
In-Reply-To: <390191@nixpkgs.nixlore.dev>
References: <390191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390191/commits/78ce7b6d17dcba3dc14f8f419956c0aa6c3f3a39
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovi-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
index 1c08f738a2e5..8e4422dc72cd 100644
--- a/pkgs/by-name/do/dovi-tool/package.nix
+++ b/pkgs/by-name/do/dovi-tool/package.nix
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "CLI tool combining multiple utilities for working with Dolby Vision";
     homepage = "https://github.com/quietvoid/dovi_tool";
-    changelog = "https://github.com/quietvoid/dovi_tool/releases";
+    changelog = "https://github.com/quietvoid/dovi_tool/releases/tag/${finalAttrs.version}";
     mainProgram = "dovi_tool";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ plamper ];
