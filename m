From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varnish: fix meta.teams usage
Date: Sun, 27 Apr 2025 01:40:33 +0000
Message-ID: <402182.patch.af5034962a48@nixpkgs.nixlore.dev>
In-Reply-To: <402182@nixpkgs.nixlore.dev>
References: <402182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402182/commits/af5034962a4814c37e00246a0120ac52eeabf0f4
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/digest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/varnish/digest.nix b/pkgs/servers/varnish/digest.nix
index 763e534a5697..21a307b0b4ba 100644
--- a/pkgs/servers/varnish/digest.nix
+++ b/pkgs/servers/varnish/digest.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Digest and HMAC vmod";
     homepage = "https://github.com/varnish/libvmod-digest";
-    inherit (varnish.meta) license platforms maintainers;
+    inherit (varnish.meta) license platforms teams;
   };
 }
