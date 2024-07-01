From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] vcpkg-tool: add meta.changelog
Date: Mon, 01 Jul 2024 18:24:43 +0000
Message-ID: <323866.patch.7ca7de55631c@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866/commits/7ca7de55631c488e654891f17b62ecc90333bede
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 5616846923aa..6f2476947e11 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -181,6 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Components of microsoft/vcpkg's binary";
     mainProgram = "vcpkg";
     homepage = "https://github.com/microsoft/vcpkg-tool";
+    changelog = "https://github.com/microsoft/vcpkg-tool/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ guekka gracicot ];
     platforms = lib.platforms.all;
