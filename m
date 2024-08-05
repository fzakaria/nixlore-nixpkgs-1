From: "qwqawawow" <40905037+qwqawawow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sniffnet: add libxkbcommon to rpath
Date: Mon, 05 Aug 2024 03:08:02 +0000
Message-ID: <332383.patch.7128e2533ddd@nixpkgs.nixlore.dev>
In-Reply-To: <332383@nixpkgs.nixlore.dev>
References: <332383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332383/commits/7128e2533dddcc2c2c832233f7c254f11a8c8caa
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/sniffnet/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/sniffnet/default.nix b/pkgs/applications/networking/sniffnet/default.nix
index cf224323062c..5c788a3e9d71 100644
--- a/pkgs/applications/networking/sniffnet/default.nix
+++ b/pkgs/applications/networking/sniffnet/default.nix
@@ -41,7 +41,6 @@ rustPlatform.buildRustPackage rec {
     xorg.libXcursor
     xorg.libXi
     xorg.libXrandr
-    libxkbcommon
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.AppKit
     rustPlatform.bindgenHook
