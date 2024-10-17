From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] trillian: remove adisbladis as maintainer
Date: Thu, 17 Oct 2024 02:38:58 +0000
Message-ID: <349184.patch.a8ecdf07aec2@nixpkgs.nixlore.dev>
In-Reply-To: <349184@nixpkgs.nixlore.dev>
References: <349184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349184/commits/a8ecdf07aec208587db134afe563394f9c5b3ed6
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trillian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/trillian/default.nix b/pkgs/tools/misc/trillian/default.nix
index 9f0cfb4d51b4..90017e2186a5 100644
--- a/pkgs/tools/misc/trillian/default.nix
+++ b/pkgs/tools/misc/trillian/default.nix
@@ -27,6 +27,6 @@ buildGoModule rec {
     homepage = "https://github.com/google/trillian";
     description = "Transparent, highly scalable and cryptographically verifiable data store";
     license = [ licenses.asl20 ];
-    maintainers = [ maintainers.adisbladis ];
+    maintainers = [ ];
   };
 }
