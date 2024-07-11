From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] narsil: add x123 as maintainer
Date: Thu, 11 Jul 2024 17:11:15 +0000
Message-ID: <326350.patch.6e44ea5353d9@nixpkgs.nixlore.dev>
In-Reply-To: <326350@nixpkgs.nixlore.dev>
References: <326350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326350/commits/6e44ea5353d9af063089206cdc2460dc429bb334
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index 3a3c98c3b8ee..be166c4b445c 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
       NarSil attempts to be an almost-faithful recreation of Sil 1.3.0,
       but based on the codebase of modern Angband.
     '';
-    maintainers = with lib.maintainers; [ nanotwerp ];
+    maintainers = with lib.maintainers; [ nanotwerp x123 ];
     license = lib.licenses.gpl2;
   };
 }
