From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xosview2: set meta.mainProgram
Date: Fri, 03 Nov 2023 21:19:47 +0000
Message-ID: <265313.patch.491cce32c36e@nixpkgs.nixlore.dev>
In-Reply-To: <265313@nixpkgs.nixlore.dev>
References: <265313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265313/commits/491cce32c36ee7adcdd82c8598196d4c271999d4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xo/xosview2/package.nix b/pkgs/by-name/xo/xosview2/package.nix
index bd4234bae190..7df6f8385939 100644
--- a/pkgs/by-name/xo/xosview2/package.nix
+++ b/pkgs/by-name/xo/xosview2/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       monitor what is going on.
     '';
     license = with licenses; [ gpl2 bsdOriginal ];
+    mainProgram = "xosview2";
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.all;
   };
