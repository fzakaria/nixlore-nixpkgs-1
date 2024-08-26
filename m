From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] onedrive: remove srgom from meta.maintainers
Date: Mon, 26 Aug 2024 00:37:21 +0000
Message-ID: <337370.patch.9a04423c504a@nixpkgs.nixlore.dev>
In-Reply-To: <337370@nixpkgs.nixlore.dev>
References: <337370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337370/commits/9a04423c504a1f94aca0f3a9a2a440891b9783d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

srgom is inactive
---
 pkgs/by-name/on/onedrive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
index d7dd30b106c8..89faea0f5657 100644
--- a/pkgs/by-name/on/onedrive/package.nix
+++ b/pkgs/by-name/on/onedrive/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     mainProgram = "onedrive";
     homepage = "https://github.com/abraunegg/onedrive";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ srgom peterhoeg bertof ];
+    maintainers = with maintainers; [ peterhoeg bertof ];
     platforms = platforms.linux;
   };
 }
