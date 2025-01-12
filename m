From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry-rofi: fix strictDeps build
Date: Sun, 12 Jan 2025 12:37:08 +0000
Message-ID: <373176.patch.ba963db727fd@nixpkgs.nixlore.dev>
In-Reply-To: <373176@nixpkgs.nixlore.dev>
References: <373176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373176/commits/ba963db727fd6186bf6ad42f9805e8ecdfdd9e14
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry-rofi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pinentry-rofi/package.nix b/pkgs/by-name/pi/pinentry-rofi/package.nix
index b97c8548c129..6912b47a2554 100644
--- a/pkgs/by-name/pi/pinentry-rofi/package.nix
+++ b/pkgs/by-name/pi/pinentry-rofi/package.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
+    guile
     pkg-config
     texinfo
     makeWrapper
