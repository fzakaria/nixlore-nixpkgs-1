From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: fix some audio issues
Date: Tue, 11 Feb 2025 09:17:34 +0000
Message-ID: <381111.patch.adcf722f6d96@nixpkgs.nixlore.dev>
In-Reply-To: <381111@nixpkgs.nixlore.dev>
References: <381111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381111/commits/adcf722f6d966c074ce7f199796373e3c0bafe30
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 006afd52d63f..feef9378133c 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -101,6 +101,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           udev
           libGL
+          libpulseaudio
         ]
       }"
 
