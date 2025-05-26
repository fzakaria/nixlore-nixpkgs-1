From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neothesia: install default soundfont
Date: Mon, 26 May 2025 13:40:18 +0000
Message-ID: <411116.patch.319e9da21c78@nixpkgs.nixlore.dev>
In-Reply-To: <411116@nixpkgs.nixlore.dev>
References: <411116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411116/commits/319e9da21c78a2a6732c3ca9eab3ed896b5bdd53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64fd6777559f309d11dda634a4219d1c1d6ff744)
---
 pkgs/by-name/ne/neothesia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 40e41361ab67..a7af2a57c9fe 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -56,8 +56,10 @@ rustPlatform.buildRustPackage {
         xorg.libXrender
       ]
     }"
+
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.desktop $out/share/applications/com.github.polymeilex.neothesia.desktop
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.png $out/share/icons/hicolor/256x256/apps/com.github.polymeilex.neothesia.png
+    install -Dm 644 default.sf2 $out/share/neothesia/default.sf2
   '';
 
   meta = {
