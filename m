From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tidal-hifi: add missing dep libGL
Date: Thu, 06 Jun 2024 01:28:58 +0000
Message-ID: <317610.patch.49175be5906a@nixpkgs.nixlore.dev>
In-Reply-To: <317610@nixpkgs.nixlore.dev>
References: <317610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317610/commits/49175be5906ab06558bc8274e6a91b0175ae3aab
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tidal-hifi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
index 2544923b198d..d1e2e392bc5f 100644
--- a/pkgs/applications/audio/tidal-hifi/default.nix
+++ b/pkgs/applications/audio/tidal-hifi/default.nix
@@ -32,6 +32,7 @@
 , systemd
 , xdg-utils
 , xorg
+, libGL
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXScrnSaver
     xorg.libxshmfence
     xorg.libXtst
+    libGL
   ];
 
   runtimeDependencies =
