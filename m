From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] signal-desktop(darwin): fix hash
Date: Tue, 28 Jan 2025 17:05:37 +0000
Message-ID: <377592.patch.5182a40bb9ab@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/5182a40bb9abd17bf4922811b251d8ecec67680f
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 257be01ccfe1f9ab98e6e8ffb837c1bc7e4d045e)
---
 pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
index 0395fde4169c..8ce2479eafd9 100644
--- a/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-desktop-darwin.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://updates.signal.org/desktop/signal-desktop-mac-universal-${finalAttrs.version}.dmg";
-    hash = "sha256-C5wzKhJcH2FJQJk5u2FGBrGDbezHBIIIUMkkVV6T8S4=";
+    hash = "sha256-bSpiK8Q5A0q4fUuVmLBaEjlVB7fXOcSHo5epelgHPA0=";
   };
   sourceRoot = ".";
 
