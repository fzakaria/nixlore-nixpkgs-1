From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] dusklight: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:32 +0000
Message-ID: <579597.patch.af1f2b6433f9@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/af1f2b6433f968e52b40f081c62357bf166e12ea
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091932.SNjRC0oREUIkfOyeCeuJpPaz64MRJ74_5Qg5dVseGvE@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/du/dusklight/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/dusklight/package.nix b/pkgs/by-name/du/dusklight/package.nix
index e9e26cbdc887..25f1db679af5 100644
--- a/pkgs/by-name/du/dusklight/package.nix
+++ b/pkgs/by-name/du/dusklight/package.nix
@@ -287,6 +287,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 \
       ../platforms/freedesktop/dev.twilitrealm.dusk.desktop \
       $out/share/applications/dev.twilitrealm.dusk.desktop
+    install -Dm644 \
+      ../platforms/freedesktop/dev.twilitrealm.dusk.metainfo.xml \
+      $out/share/metainfo/dev.twilitrealm.dusk.metainfo.xml
 
     for size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512 1024x1024; do
       install -Dm644 \
