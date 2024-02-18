From: "Thomas Laich" <thomaslaich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantomas: add darwin platforms
Date: Sun, 18 Feb 2024 17:54:39 +0000
Message-ID: <289791.patch.bf302e91448d@nixpkgs.nixlore.dev>
In-Reply-To: <289791@nixpkgs.nixlore.dev>
References: <289791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289791/commits/bf302e91448d0f0a25b37ba5430832f3b9eb4222
X-GitHub-Login: thomaslaich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fantomas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index 8461ab3c29cf..b0e3677a9230 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -10,7 +10,7 @@ buildDotnetGlobalTool {
     description = "F# source code formatter";
     homepage = "https://github.com/fsprojects/fantomas";
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ mikaelfangel ];
     mainProgram = "fantomas";
   };
