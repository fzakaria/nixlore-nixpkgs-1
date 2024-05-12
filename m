From: "acesyde" <acesyde@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitversion: add darwin and windows platforms
Date: Sun, 12 May 2024 08:57:27 +0000
Message-ID: <311020.patch.4311c8c3fb5c@nixpkgs.nixlore.dev>
In-Reply-To: <311020@nixpkgs.nixlore.dev>
References: <311020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311020/commits/4311c8c3fb5c9b936991a0fc33d0673150e2808d
X-GitHub-Login: acesyde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitversion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitversion/package.nix b/pkgs/by-name/gi/gitversion/package.nix
index 871ccf82b4d4..16c3d586dc8a 100644
--- a/pkgs/by-name/gi/gitversion/package.nix
+++ b/pkgs/by-name/gi/gitversion/package.nix
@@ -14,7 +14,7 @@ buildDotnetGlobalTool {
     homepage = "https://gitversion.net/";
     downloadPage = "https://github.com/GitTools/GitVersion";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.windows ++ platforms.darwin;
     maintainers = with maintainers; [ acesyde ];
   };
 }
