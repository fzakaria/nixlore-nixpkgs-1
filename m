From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hdr10plus_tool: point to concrete release changelog
Date: Fri, 14 Mar 2025 20:28:49 +0000
Message-ID: <389931.patch.3433f25aa81f@nixpkgs.nixlore.dev>
In-Reply-To: <389931@nixpkgs.nixlore.dev>
References: <389931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389931/commits/3433f25aa81f11dcccb188a6d98b36abfdfa3ca3
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index 9299ac485af5..215136650e39 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = with lib; {
     description = "CLI utility to work with HDR10+ in HEVC files.";
     homepage = "https://github.com/quietvoid/hdr10plus_tool";
-    changelog = "https://github.com/quietvoid/hdr10plus_tool/releases";
+    changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${finalAttrs.version}";
     license = licenses.mit;
     maintainers = with maintainers; [ johnrtitor ];
     mainProgram = "hdr10plus_tool";
