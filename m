From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gale: use simplify overriding logic for cargo-tauri_2.hook
Date: Sun, 20 Oct 2024 11:18:58 +0000
Message-ID: <350002.patch.553a4c457ff9@nixpkgs.nixlore.dev>
In-Reply-To: <350002@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002/commits/553a4c457ff925317a25ca1b31ce040425844361
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index c7863715c7ae..2c6aa855c6b2 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     npmHooks.npmConfigHook
     nodejs
     rustPlatform.cargoSetupHook
-    (cargo-tauri.hook.override { cargo-tauri = cargo-tauri_2; })
+    cargo-tauri_2.hook
     rustPlatform.cargoCheckHook
     pkg-config
     wrapGAppsHook3
