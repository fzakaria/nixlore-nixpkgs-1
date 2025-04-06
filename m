From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/dn/dns-root-data/package.nix
Date: Sun, 06 Apr 2025 18:07:41 +0000
Message-ID: <396613.patch.3d7333403c48@nixpkgs.nixlore.dev>
In-Reply-To: <396613@nixpkgs.nixlore.dev>
References: <396613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396613/commits/3d7333403c4809e7437d3dc9f04e1ccf76def67e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/dn/dns-root-data/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dns-root-data/package.nix b/pkgs/by-name/dn/dns-root-data/package.nix
index 2fd95a03a9ef..73846692747d 100644
--- a/pkgs/by-name/dn/dns-root-data/package.nix
+++ b/pkgs/by-name/dn/dns-root-data/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    homepage = "https://data.iana.org/root-anchors/";
+    homepage = "https://www.iana.org/domains/root/files";
     description = "DNS root data including root zone and DNSSEC key";
     maintainers = with maintainers; [
       fpletz
