From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] xosview2: set meta.mainProgram
Date: Mon, 16 Oct 2023 13:01:32 +0000
Message-ID: <261410.patch.512cd28980d8@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410/commits/512cd28980d819e77dbebbe93a5ea22d45971434
X-GitHub-Login: nviets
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
