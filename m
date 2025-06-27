From: "Gabriel Volpe" <volpegabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juno-theme: 0.0.1 -> 0.0.3
Date: Fri, 27 Jun 2025 15:17:48 +0000
Message-ID: <420559.patch.9c64ab862f61@nixpkgs.nixlore.dev>
In-Reply-To: <420559@nixpkgs.nixlore.dev>
References: <420559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420559/commits/9c64ab862f61bf7a0b09eb8ae473c73865927bc7
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juno-theme/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ju/juno-theme/package.nix b/pkgs/by-name/ju/juno-theme/package.nix
index ffbb0524b921..50491498c47f 100644
--- a/pkgs/by-name/ju/juno-theme/package.nix
+++ b/pkgs/by-name/ju/juno-theme/package.nix
@@ -7,24 +7,24 @@
 
 stdenv.mkDerivation rec {
   pname = "juno";
-  version = "0.0.1";
+  version = "0.0.3";
 
   srcs = [
     (fetchurl {
       url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno.tar.xz";
-      sha256 = "1cghsn9qagcf1nlga5cal0aqch6hkjm5wk6ja791zxhdqy3crx1i";
+      sha256 = "sha256-G/H5FZ6VSLHwtMtttRafvPFE2sd30FHbep/0i4dGfl8=";
     })
     (fetchurl {
       url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno-mirage.tar.xz";
-      sha256 = "0zh6bc85svmwh8qrhpn8mim0pj322x2x2i9sxnp7p1938p5z5m2b";
+      sha256 = "sha256-VU8uNH6T9FyOWgIfsGCCihnX3uHfOy6dXsANWKRPQ1c=";
     })
     (fetchurl {
       url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno-ocean.tar.xz";
-      sha256 = "0m2wgmcn12dfq5badzlpzjc8792ba9hi32c79vfvqawdn1q3hrdx";
+      sha256 = "sha256-OeMXR0nE9aUmwAGfOAfbNP2Rgvv1u/2vj3LKb88mD1s=";
     })
     (fetchurl {
       url = "https://github.com/gvolpe/Juno/releases/download/${version}/Juno-palenight.tar.xz";
-      sha256 = "1hn2l0m76x61ixjd253hi7czm65asdjdhqvvlv7idbccc40pvrak";
+      sha256 = "sha256-DP3fKXYxUHpsw0msfPAZB3UtEa6CCOfqsabAmsmWq44=";
     })
   ];
 
