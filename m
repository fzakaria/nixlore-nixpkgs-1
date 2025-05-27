From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nekoray: install icon
Date: Tue, 27 May 2025 07:43:40 +0000
Message-ID: <411323.patch.84bc060f6497@nixpkgs.nixlore.dev>
In-Reply-To: <411323@nixpkgs.nixlore.dev>
References: <411323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411323/commits/84bc060f64978f0bc0ba1a3efcd22d14ea44b24f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd6a75f099be6b015aa17f3e8a733cdef44cd724)
---
 pkgs/by-name/ne/nekoray/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index fc524827a1d6..3a5927a83f28 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 nekoray "$out/share/nekoray/nekoray"
+
+    install -Dm644 "$src/res/public/nekobox.png" "$out/share/pixmaps/nekoray.png"
+
     mkdir -p "$out/bin"
     ln -s "$out/share/nekoray/nekoray" "$out/bin"
 
