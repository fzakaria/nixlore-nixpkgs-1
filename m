From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] dovi-tool: point changelog to concrete release
Date: Sun, 16 Mar 2025 12:37:29 +0000
Message-ID: <390376.patch.347b510ba1eb@nixpkgs.nixlore.dev>
In-Reply-To: <390376@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376/commits/347b510ba1eb0ad6ca1ff5c52783c831080ace09
X-GitHub-Login: ners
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
