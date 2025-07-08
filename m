From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stirling-pdf: Switch to MIT license
Date: Tue, 08 Jul 2025 20:38:23 +0000
Message-ID: <423606.patch.9b307c42f0ee@nixpkgs.nixlore.dev>
In-Reply-To: <423606@nixpkgs.nixlore.dev>
References: <423606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423606/commits/9b307c42f0ee13e0f75e33cf4df03cfe2d267b4f
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stirling-Tools/Stirling-PDF/commit/da6b66e19992486d100bfb48277da46ecdd63e87
---
 pkgs/by-name/st/stirling-pdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 92af540bed49..51f64c4e4aee 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v${finalAttrs.version}";
     description = "Locally hosted web application that allows you to perform various operations on PDF files";
     homepage = "https://github.com/Stirling-Tools/Stirling-PDF";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.mit;
     mainProgram = "Stirling-PDF";
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = jre.meta.platforms;
