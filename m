From: "Michael Glass" <me@mike.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mydumper: add michaelglass as maintainer
Date: Mon, 08 Jul 2024 15:40:40 +0000
Message-ID: <325566.patch.c5610aa78056@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566/commits/c5610aa78056cf6e3ee5a4b26ac1894ff1a816a2
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 07a9f86a4814..a3810f392886 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/mydumper/mydumper/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with maintainers; [ izorkin ];
+    maintainers = with maintainers; [ izorkin michaelglass ];
   };
 }
