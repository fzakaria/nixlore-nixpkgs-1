From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blaze: darwin support
Date: Mon, 24 Jun 2024 19:58:48 +0000
Message-ID: <322251.patch.b7e7ac1c80fb@nixpkgs.nixlore.dev>
In-Reply-To: <322251@nixpkgs.nixlore.dev>
References: <322251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322251/commits/b7e7ac1c80fb371931460f47ee9601a9e15061e5
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/blaze/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/blaze/default.nix b/pkgs/development/libraries/blaze/default.nix
index ad68b6df4d59..70d7cdff13b4 100644
--- a/pkgs/development/libraries/blaze/default.nix
+++ b/pkgs/development/libraries/blaze/default.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://bitbucket.org/blaze-lib/blaze";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ Madouura ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 })
