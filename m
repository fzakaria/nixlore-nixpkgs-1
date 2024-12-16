From: "Lenivaya" <danylo.osipchuk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: add platforms in package definition
Date: Mon, 16 Dec 2024 17:48:39 +0000
Message-ID: <365656.patch.11e950a3f3e5@nixpkgs.nixlore.dev>
In-Reply-To: <365656@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656/commits/11e950a3f3e596f8362fe222f1ac32edf8de0dd7
X-GitHub-Login: cureforpain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-hls-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
index c81c51fd9216..1319ecf09bcf 100644
--- a/pkgs/by-name/tw/twitch-hls-client/package.nix
+++ b/pkgs/by-name/tw/twitch-hls-client/package.nix
@@ -31,5 +31,6 @@ rustPlatform.buildRustPackage {
     maintainers = with maintainers; [ lenivaya ];
     mainProgram = "twitch-hls-client";
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    platforms = platforms.all;
   };
 }
