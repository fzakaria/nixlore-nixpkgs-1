From: "minfrin" <minfrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Unbound library is in the unbound package
Date: Sat, 30 Nov 2024 08:41:33 +0000
Message-ID: <360341.patch.cbea2ac498fb@nixpkgs.nixlore.dev>
In-Reply-To: <360341@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341/commits/cbea2ac498fb245e31815972d49acfaa12b727d7
X-GitHub-Login: minfrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/re/redwax-tool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
index 0f41c8402a61..ff9592144db7 100644
--- a/pkgs/by-name/re/redwax-tool/package.nix
+++ b/pkgs/by-name/re/redwax-tool/package.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchsvn
 , autoreconfHook, pkg-config, txt2man, which
-, openssl, nss, p11-kit, libical, ldns, libunbound, apr, aprutil
+, openssl, nss, p11-kit, libical, ldns, unbound, apr, aprutil
 }:
 
 stdenv.mkDerivation rec {
