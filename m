From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tinyemu: remove jhhuh from meta.maintainers [inactivity] [no orphans]
Date: Mon, 05 Aug 2024 13:20:21 +0000
Message-ID: <332482.patch.f0b2a9d5a90d@nixpkgs.nixlore.dev>
In-Reply-To: <332482@nixpkgs.nixlore.dev>
References: <332482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332482/commits/f0b2a9d5a90df42edf57f3db280cb336ce932bca
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/tinyemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/tinyemu/default.nix b/pkgs/applications/emulators/tinyemu/default.nix
index 31dbfc9c23db..15a431adb633 100644
--- a/pkgs/applications/emulators/tinyemu/default.nix
+++ b/pkgs/applications/emulators/tinyemu/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       purpose is to be small and simple while being complete.
     '';
     license = with licenses; [ mit bsd2 ];
-    maintainers = with maintainers; [ jhhuh AndersonTorres ];
+    maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.linux;
   };
 }
