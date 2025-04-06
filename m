From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dns-root-data: add missing homepage
Date: Sun, 06 Apr 2025 18:07:40 +0000
Message-ID: <396613.patch.31632f5ee7cf@nixpkgs.nixlore.dev>
In-Reply-To: <396613@nixpkgs.nixlore.dev>
References: <396613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396613/commits/31632f5ee7cf8bbf76a26e80cf355931cdc4d0e0
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-root-data/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dns-root-data/package.nix b/pkgs/by-name/dn/dns-root-data/package.nix
index 76c420f7d056..2fd95a03a9ef 100644
--- a/pkgs/by-name/dn/dns-root-data/package.nix
+++ b/pkgs/by-name/dn/dns-root-data/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
+    homepage = "https://data.iana.org/root-anchors/";
     description = "DNS root data including root zone and DNSSEC key";
     maintainers = with maintainers; [
       fpletz
