From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak5_client: add mesa dependency
Date: Sun, 14 Jul 2024 19:18:05 +0000
Message-ID: <327186.patch.2182206180b3@nixpkgs.nixlore.dev>
In-Reply-To: <327186@nixpkgs.nixlore.dev>
References: <327186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327186/commits/2182206180b32b440b9e6ffb08e0fa0298c01034
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't require mesa.drivers, but it does require libgbm
---
 .../networking/instant-messengers/teamspeak/client5.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
index e577aa110fc9..c66c765a5038 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
     libnotify
     libpulseaudio
     libxkbcommon
+    mesa
     nss
     xorg.libX11
     xorg.libXScrnSaver
