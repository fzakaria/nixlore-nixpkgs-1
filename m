From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zulip: expand platforms to all Linux
Date: Fri, 06 Dec 2024 12:48:10 +0000
Message-ID: <362394.patch.1d48b03ec679@nixpkgs.nixlore.dev>
In-Reply-To: <362394@nixpkgs.nixlore.dev>
References: <362394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362394/commits/1d48b03ec67943361362c541bb501ba792c69f85
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29d7565e1bf51275ec74db901f24008cf56c03ea)
---
 pkgs/by-name/zu/zulip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
index 9604662d77d0..27f9b0a4cc2a 100644
--- a/pkgs/by-name/zu/zulip/package.nix
+++ b/pkgs/by-name/zu/zulip/package.nix
@@ -74,7 +74,7 @@ buildNpmPackage rec {
     homepage = "https://zulip.com";
     license = licenses.asl20;
     maintainers = with maintainers; [ andersk ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "zulip";
   };
 }
