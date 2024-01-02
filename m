From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sudo: add isc and bsd1 license and remove sudo license
Date: Tue, 02 Jan 2024 21:43:16 +0000
Message-ID: <278356.patch.329b240f3ca9@nixpkgs.nixlore.dev>
In-Reply-To: <278356@nixpkgs.nixlore.dev>
References: <278356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278356/commits/329b240f3ca93d64a4e017f3a565663d7ab555a9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index 0f1cc974b4b3..92c49fb29d6b 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
       '';
     homepage = "https://www.sudo.ws/";
     # From https://www.sudo.ws/about/license/
-    license = with licenses; [ sudo bsd2 bsd3 zlib ];
+    license = with licenses; [ isc bsd1 bsd2 bsd3 zlib ];
     maintainers = with maintainers; [ delroth ];
     platforms = platforms.linux;
   };
