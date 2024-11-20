From: "Alxhr0" <92590433+Alxhr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix package.nix
Date: Wed, 20 Nov 2024 23:21:20 +0000
Message-ID: <357706.patch.bc0a8884755d@nixpkgs.nixlore.dev>
In-Reply-To: <357706@nixpkgs.nixlore.dev>
References: <357706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357706/commits/bc0a8884755d3686afa305bfe8bf1a763e931e69
X-GitHub-Login: Alxhr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibata-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bibata-cursors/package.nix b/pkgs/by-name/bi/bibata-cursors/package.nix
index 0ce528c0927f..dda08f8f8c8b 100644
--- a/pkgs/by-name/bi/bibata-cursors/package.nix
+++ b/pkgs/by-name/bi/bibata-cursors/package.nix
@@ -55,4 +55,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ rawkode AdsonCicilioti ];
   };
-}
\ No newline at end of file
+}
