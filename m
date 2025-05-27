From: "Erwin Boskma" <erwin@datarift.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] updfparser: Update homepage URL
Date: Tue, 27 May 2025 14:37:49 +0000
Message-ID: <411429.patch.6d6550b6c496@nixpkgs.nixlore.dev>
In-Reply-To: <411429@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429/commits/6d6550b6c496973cc28b79af5e329ab19389c8ab
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updfparser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/updfparser/package.nix b/pkgs/by-name/up/updfparser/package.nix
index c82d453e7a81..d90095be538b 100644
--- a/pkgs/by-name/up/updfparser/package.nix
+++ b/pkgs/by-name/up/updfparser/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Very simple PDF parser";
-    homepage = "https://indefero.soutade.fr/p/updfparser";
+    homepage = "https://forge.soutade.fr/soutade/updfparser";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ autumnal ];
     platforms = platforms.all;
