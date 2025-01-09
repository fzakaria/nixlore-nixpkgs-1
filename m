From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone: symlink sounds
Date: Thu, 09 Jan 2025 14:11:48 +0000
Message-ID: <372384.patch.ba22f01889d9@nixpkgs.nixlore.dev>
In-Reply-To: <372384@nixpkgs.nixlore.dev>
References: <372384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372384/commits/ba22f01889d96104ad4fae34a1b149be4280ad43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a952664c4350f3e97c74a61c30111cf8bc520d1)
---
 .../networking/instant-messengers/linphone/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
index b762d87a4866..84bc3da601e6 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/default.nix
@@ -126,6 +126,7 @@ mkDerivation rec {
 
     mkdir -p $out/share/belr/grammars
     ln -s ${liblinphone}/share/belr/grammars/* $out/share/belr/grammars/
+    ln -s ${liblinphone}/share/sounds/linphone/* $out/share/sounds/linphone/
     ln -s ${belle-sip}/share/belr/grammars/* $out/share/belr/grammars/
 
     wrapProgram $out/bin/linphone \
