From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] readest: remove nayeko from maintainers
Date: Fri, 14 Mar 2025 22:03:30 +0000
Message-ID: <389955.patch.8ff9b40631a7@nixpkgs.nixlore.dev>
In-Reply-To: <389955@nixpkgs.nixlore.dev>
References: <389955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389955/commits/8ff9b40631a72609d55d57aa6c81ef361b4af961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 0bc63d1fab9e..11a89acba5c9 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -98,7 +98,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/readest/readest/releases/tag/v${version}";
     mainProgram = "readest";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ nayeko ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 }
