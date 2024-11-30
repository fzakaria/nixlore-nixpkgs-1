From: "Graham Leggett" <minfrin@sharp.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Fetchsvn becomes fetchurl.
Date: Sat, 30 Nov 2024 08:41:34 +0000
Message-ID: <360341.patch.3566deb666d1@nixpkgs.nixlore.dev>
In-Reply-To: <360341@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341/commits/3566deb666d11ce484d359639a07145e7780bf9e
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redwax-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index 0f41c8402a61..c03463a9a468 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchsvn
+{ lib, stdenv, fetchurl
 , autoreconfHook, pkg-config, txt2man, which
 , openssl, nss, p11-kit, libical, ldns, libunbound, apr, aprutil
 }:
