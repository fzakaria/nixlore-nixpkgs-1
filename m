From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/65] ipmiutil: 3.1.6 -> 3.2.0
Date: Sat, 28 Dec 2024 23:18:54 +0000
Message-ID: <368949.patch.174ae1b581dd@nixpkgs.nixlore.dev>
In-Reply-To: <368949@nixpkgs.nixlore.dev>
References: <368949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368949/commits/174ae1b581ddd6d5a6c55684da392e0baf500b1e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main motivation for this is to fix the build.
---
 pkgs/by-name/ip/ipmiutil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipmiutil/package.nix b/pkgs/by-name/ip/ipmiutil/package.nix
index 8d1aaec06331..7e4674feb37d 100644
--- a/pkgs/by-name/ip/ipmiutil/package.nix
+++ b/pkgs/by-name/ip/ipmiutil/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ipmiutil";
-  version = "3.1.6";
+  version = "3.2.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/ipmiutil/pmiutil-${version}.tar.gz";
-    sha256 = "0jlfb4firph3hc0854n7cw7yjwlax3wdxn37r2jl0l94dj684548";
+    url = "mirror://sourceforge/project/ipmiutil/ipmiutil-${version}.tar.gz";
+    sha256 = "0xhanz27qnd92qvmjyb72314pf06a113nnwnirnsxrhy7inxnb9y";
   };
 
   buildInputs = [ openssl ];
