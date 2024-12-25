From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freenet: add mainProgram
Date: Wed, 25 Dec 2024 16:08:15 +0000
Message-ID: <368152.patch.ff8e6f303383@nixpkgs.nixlore.dev>
In-Reply-To: <368152@nixpkgs.nixlore.dev>
References: <368152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368152/commits/ff8e6f3033834cb52beffbf5e3d49c8725dc104b
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freenet/package.nix b/pkgs/by-name/fr/freenet/package.nix
index 05150b011732..2d69097c057f 100644
--- a/pkgs/by-name/fr/freenet/package.nix
+++ b/pkgs/by-name/fr/freenet/package.nix
@@ -98,5 +98,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ nagy ];
     platforms = with lib.platforms; linux;
     changelog = "https://github.com/freenet/fred/blob/build${version}/NEWS.md";
+    mainProgram = "freenet";
   };
 }
