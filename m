From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckstation-bin: 0.1-7294 -> 0.1-7371
Date: Wed, 30 Oct 2024 12:35:00 +0000
Message-ID: <352364.patch.e4eab5f5e60a@nixpkgs.nixlore.dev>
In-Reply-To: <352364@nixpkgs.nixlore.dev>
References: <352364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352364/commits/e4eab5f5e60a8dd3ad02d43794b7db33904b75b9
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckstation-bin/package.nix b/pkgs/by-name/du/duckstation-bin/package.nix
index 2deddb86cbe0..8349b98ef84f 100644
--- a/pkgs/by-name/du/duckstation-bin/package.nix
+++ b/pkgs/by-name/du/duckstation-bin/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "duckstation-bin";
-  version = "0.1-7294";
+  version = "0.1-7371";
 
   src = fetchurl {
     url = "https://github.com/stenzek/duckstation/releases/download/v${finalAttrs.version}/duckstation-mac-release.zip";
-    hash = "sha256-33aipZjYJOquQBbe8Ve9KRfLGW29v9xoztUsaY8LAjw=";
+    hash = "sha256-ukORbTG0lZIsUInkEnyPB9+PwFxxK5hbgj9D6tjOEAY=";
   };
 
   nativeBuildInputs = [ unzip ];
