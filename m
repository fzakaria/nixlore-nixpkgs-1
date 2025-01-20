From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dino: remove tomfitzhenry@ as maintainer
Date: Mon, 20 Jan 2025 10:00:39 +0000
Message-ID: <375296.patch.0e8c154442d1@nixpkgs.nixlore.dev>
In-Reply-To: <375296@nixpkgs.nixlore.dev>
References: <375296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375296/commits/0e8c154442d1d59dabbc729d100ca9a8d8243a7a
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not been a user for a while. :/
---
 .../applications/networking/instant-messengers/dino/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 147db575ae63..5b4d8de6c1bb 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -125,6 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/dino/dino";
     license = licenses.gpl3Plus;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ qyliss tomfitzhenry ];
+    maintainers = with maintainers; [ qyliss ];
   };
 })
