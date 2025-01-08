From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphone: symlink sounds
Date: Wed, 08 Jan 2025 13:41:12 +0000
Message-ID: <372140.patch.6a952664c435@nixpkgs.nixlore.dev>
In-Reply-To: <372140@nixpkgs.nixlore.dev>
References: <372140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372140/commits/6a952664c4350f3e97c74a61c30111cf8bc520d1
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
