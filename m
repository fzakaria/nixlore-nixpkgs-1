From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zed-editor: add lucasew as maintainer
Date: Wed, 18 Jun 2025 14:31:07 +0000
Message-ID: <417872.patch.a1b45bf5813f@nixpkgs.nixlore.dev>
In-Reply-To: <417872@nixpkgs.nixlore.dev>
References: <417872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417872/commits/a1b45bf5813fc9b7cee7dc61e26a4cac17124337
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ze/zed-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 9a0787af7f57..b195ac4a8f42 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -341,6 +341,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       GaetanLepage
       niklaskorz
+      lucasew
     ];
     mainProgram = "zeditor";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
