From: =?utf-8?b?UMOpdGVyIEJvaG5lciAoeHp2Zik=?= <peter@bohner.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adns: remove defunct ftp source url
Date: Fri, 26 Apr 2024 08:38:24 +0000
Message-ID: <306935.patch.72ca591caf62@nixpkgs.nixlore.dev>
In-Reply-To: <306935@nixpkgs.nixlore.dev>
References: <306935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306935/commits/72ca591caf62a5d31bd3d6ad13b26c428c3d1f05
X-GitHub-Login: x-zvf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ftp server no longer exists. Note: this project also exists as
a git repository, but switching to that would involve a huge rebuild.
See #306737.
---
 pkgs/development/libraries/adns/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/adns/default.nix b/pkgs/development/libraries/adns/default.nix
index 50483758beb5..42edfc190c09 100644
--- a/pkgs/development/libraries/adns/default.nix
+++ b/pkgs/development/libraries/adns/default.nix
@@ -7,7 +7,6 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     urls = [
       "https://www.chiark.greenend.org.uk/~ian/adns/ftp/adns-${version}.tar.gz"
-      "ftp://ftp.chiark.greenend.org.uk/users/ian/adns/adns-${version}.tar.gz"
       "mirror://gnu/adns/adns-${version}.tar.gz"
     ];
     sha256 = "1pi0xl07pav4zm2jrbrfpv43s1r1q1y12awgak8k7q41m5jp4hpv";
