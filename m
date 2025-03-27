From: "Adrian G L" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapscii: mark as broken
Date: Thu, 27 Mar 2025 12:45:06 +0000
Message-ID: <393712.patch.4112eb5f840d@nixpkgs.nixlore.dev>
In-Reply-To: <393712@nixpkgs.nixlore.dev>
References: <393712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393712/commits/4112eb5f840d94d48b4e8ae823568e5c4aa70076
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapscii/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mapscii/package.nix b/pkgs/by-name/ma/mapscii/package.nix
index 1fb76d1b3f1c..01fd43c87c23 100644
--- a/pkgs/by-name/ma/mapscii/package.nix
+++ b/pkgs/by-name/ma/mapscii/package.nix
@@ -25,5 +25,6 @@ buildNpmPackage rec {
     maintainers = with maintainers; [ kinzoku ];
     mainProgram = "mapscii";
     platforms = platforms.all;
+    broken = true;
   };
 }
