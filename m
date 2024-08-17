From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bt-migrate: mark as broken
Date: Sat, 17 Aug 2024 05:34:59 +0000
Message-ID: <335293.patch.9466afacfe1e@nixpkgs.nixlore.dev>
In-Reply-To: <335293@nixpkgs.nixlore.dev>
References: <335293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335293/commits/9466afacfe1e5ce6c1af1eced501892cad8cfbde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/bt-migrate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bt/bt-migrate/package.nix b/pkgs/by-name/bt/bt-migrate/package.nix
index e10258e9c8c1..e5b52b10d8a8 100644
--- a/pkgs/by-name/bt/bt-migrate/package.nix
+++ b/pkgs/by-name/bt/bt-migrate/package.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ ambroisie ];
     mainProgram = "BtMigrate";
     platforms = platforms.all;
+    broken = true; # https://github.com/mikedld/bt-migrate/issues/26
   };
 }
