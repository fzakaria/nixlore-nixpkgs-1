From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grim: khaneliman adopt package
Date: Mon, 02 Dec 2024 15:36:31 +0000
Message-ID: <361124.patch.8f5afb644388@nixpkgs.nixlore.dev>
In-Reply-To: <361124@nixpkgs.nixlore.dev>
References: <361124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361124/commits/8f5afb64438861aa3086e1edb1539bc1483d904e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grim/package.nix b/pkgs/by-name/gr/grim/package.nix
index c728f5f19aa2..7a226b0884e5 100644
--- a/pkgs/by-name/gr/grim/package.nix
+++ b/pkgs/by-name/gr/grim/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Grab images from a Wayland compositor";
     license = lib.licenses.mit;
     mainProgram = "grim";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ khaneliman ];
     platforms = lib.platforms.linux;
   };
 })
