From: "ProminentRetail" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-gui: fix desktop icon
Date: Mon, 16 Oct 2023 12:18:53 +0000
Message-ID: <261401.patch.5bf4f24e2e56@nixpkgs.nixlore.dev>
In-Reply-To: <261401@nixpkgs.nixlore.dev>
References: <261401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261401/commits/5bf4f24e2e56c1cd3f9a38879cc01d0cedf88ae4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cba56553798b7f65e92f5811880c8fd8ac16625f)
---
 pkgs/applications/blockchains/monero-gui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
index 53fe5976ed50..c75d9152f6ab 100644
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ b/pkgs/applications/blockchains/monero-gui/default.nix
@@ -88,8 +88,8 @@ stdenv.mkDerivation rec {
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
       install -Dm644 \
-        -t $out/share/icons/hicolor/$size/apps/monero.png \
-        $src/images/appicons/$size.png
+        $src/images/appicons/$size.png \
+        $out/share/icons/hicolor/$size/apps/monero.png
     done;
   '';
 
