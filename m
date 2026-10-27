From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] bugdom: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:28 +0000
Message-ID: <579597.patch.6aee03452de8@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/6aee03452de8475476f8504f590170409592cc31
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091928.aMipZKmA-Cg-MUJNdYhorpd56Y138TfLl8Q4hxzNuVs@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/bu/bugdom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/bugdom/package.nix b/pkgs/by-name/bu/bugdom/package.nix
index 20f0328b9544..4a782adb6c6f 100644
--- a/pkgs/by-name/bu/bugdom/package.nix
+++ b/pkgs/by-name/bu/bugdom/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
         wrapProgram $out/bin/Bugdom --run "cd $out/share/bugdom"
         install -Dm644 $src/packaging/io.jor.bugdom.desktop $out/share/applications/io.jor.bugdom.desktop
         install -Dm644 $src/packaging/io.jor.bugdom.png -t $out/share/icons/hicolor/512x512/apps
+        install -Dm644 $src/packaging/io.jor.bugdom.appdata.xml -t $out/share/metainfo
       ''
   )
   + ''
