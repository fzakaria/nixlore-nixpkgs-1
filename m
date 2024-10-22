From: "Further" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apache-modules.mod_dnssd: fix path link
Date: Tue, 22 Oct 2024 05:36:09 +0000
Message-ID: <350409.patch.77b9339c6cd0@nixpkgs.nixlore.dev>
In-Reply-To: <350409@nixpkgs.nixlore.dev>
References: <350409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350409/commits/77b9339c6cd00958fc03402b92de7cd16a41c121
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_dnssd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
index 5e308c0b9cf0..03b3ef18dee8 100644
--- a/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_dnssd/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ apacheHttpd avahi apr ];
 
   patches = [ (fetchpatch {
-    url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/10:/debian/patches/port-for-apache2.4.patch";
+    url = "https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/vivid/mod-dnssd/vivid/download/10/debian/patches/port-for-apache2.4.patch";
     sha256 = "1hgcxwy1q8fsxfqyg95w8m45zbvxzskf1jxd87ljj57l7x1wwp4r";
   }) ];
 
