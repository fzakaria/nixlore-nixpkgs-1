From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] js8call: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:40 +0000
Message-ID: <579597.patch.bc2275e93c8c@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/bc2275e93c8c31495e6ee27559eeabbc5fa31c99
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091940.HvefVVdihehLFNPgrks7wxt_YpN_ziJI--OzCNXiwlk@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/js/js8call/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
index d7066c208bf4..9e7f0373caad 100644
--- a/pkgs/by-name/js/js8call/package.nix
+++ b/pkgs/by-name/js/js8call/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp ../LICENSE ../README.md $out/share/doc/js8call
     cp ../artwork/js8call_icon.png $out/share/icons/hicolor/128x128/apps
     cp ../.github/workflows/misc/JS8Call.desktop $out/share/applications
+    install -Dm644 ../.github/workflows/misc/JS8Call.appdata.xml $out/share/metainfo/io.github.JS8Call_improved.JS8Call.metainfo.xml
     runHook postInstall
   '';
 
