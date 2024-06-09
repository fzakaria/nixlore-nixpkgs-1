From: "Cazim Hysi" <cazim.hysi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dungeondraft: init at 1.1.0.6
Date: Sun, 09 Jun 2024 14:51:07 +0000
Message-ID: <318542.patch.f0eb1bede5dd@nixpkgs.nixlore.dev>
In-Reply-To: <318542@nixpkgs.nixlore.dev>
References: <318542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318542/commits/f0eb1bede5dd0a7915c0d90a6b7b0327dd13fe46
X-GitHub-Login: chysi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dungeondraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
index 2b67bedaa343..db4d6278c513 100644
--- a/pkgs/by-name/du/dungeondraft/package.nix
+++ b/pkgs/by-name/du/dungeondraft/package.nix
@@ -4,7 +4,7 @@
 , autoPatchelfHook
 , makeWrapper
 , dpkg
-, alsaLib
+, alsa-lib
 , eudev
 , gnome
 , libglvnd
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
   buildInputs = [
-    alsaLib
+    alsa-lib
     eudev
     gnome.zenity
     libglvnd
