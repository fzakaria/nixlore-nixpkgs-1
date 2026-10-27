From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] cro-mag-rally: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:30 +0000
Message-ID: <579597.patch.1e7795f37cd3@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/1e7795f37cd38ce9353ff2bf020fadbe2ad1bad1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091930.bLVCiNmc3fEqzmnJKkCVI7n3u_89rMrclOn_2lcketw@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index 56ba7a79fbe3..2b8218847de4 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/CroMagRally --chdir $out/share/CroMagRally
     install -Dm644 ../packaging/io.jor.cromagrally.desktop $out/share/applications/cromagrally.desktop
     install -Dm644 ../packaging/io.jor.cromagrally.png -t $out/share/icons/hicolor/256x256/apps/
+    install -Dm644 ../packaging/io.jor.cromagrally.appdata.xml -t $out/share/metainfo
 
     runHook postInstall
   '';
