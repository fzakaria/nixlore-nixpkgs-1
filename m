From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/42] nanosaur2: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:47 +0000
Message-ID: <579597.patch.318006c10c9d@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/318006c10c9dfc05eb318681a0685e282c9054ba
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091947.ef7KoeHrjyKRSKorYeqBOFEUXRuCpfxnKizrfUl6pJ0@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/na/nanosaur2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nanosaur2/package.nix b/pkgs/by-name/na/nanosaur2/package.nix
index 7e4b31dbf7d4..82313b99c222 100644
--- a/pkgs/by-name/na/nanosaur2/package.nix
+++ b/pkgs/by-name/na/nanosaur2/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/Nanosaur2 --chdir "$out/share/Nanosaur2"
     install -Dm644 $src/packaging/io.jor.nanosaur2.desktop $out/share/applications/nanosaur2.desktop
     install -Dm644 $src/packaging/io.jor.nanosaur2.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm644 $src/packaging/io.jor.nanosaur2.appdata.xml -t $out/share/metainfo
     runHook postInstall
   '';
 
