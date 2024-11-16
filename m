From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spread: remove platforms.linux limitation
Date: Sat, 16 Nov 2024 08:47:37 +0000
Message-ID: <356405.patch.9e82c79d0d55@nixpkgs.nixlore.dev>
In-Reply-To: <356405@nixpkgs.nixlore.dev>
References: <356405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356405/commits/9e82c79d0d553d3c4697879299afa39f9298eee2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 665d6f669318fb9e8f60faa4b43ba0391d00be28)
---
 pkgs/by-name/sp/spread/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spread/package.nix b/pkgs/by-name/sp/spread/package.nix
index 4fb6a143e051..51fbc76bc708 100644
--- a/pkgs/by-name/sp/spread/package.nix
+++ b/pkgs/by-name/sp/spread/package.nix
@@ -61,6 +61,6 @@ buildGoModule {
     description = "Convenient full-system test (task) distribution";
     homepage = "https://github.com/snapcore/spread";
     maintainers = with lib.maintainers; [ jnsgruk ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
