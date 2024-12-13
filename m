From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prs: maintainers: remove dotlambda; add colemickens
Date: Fri, 13 Dec 2024 14:48:11 +0000
Message-ID: <364943.patch.9cc0aa17bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <364943@nixpkgs.nixlore.dev>
References: <364943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364943/commits/9cc0aa17bfbedde8214c64a8d1a0bf1a21be89d6
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
index 0426f30878c1..6fe1901c7c9c 100644
--- a/pkgs/by-name/pr/prs/package.nix
+++ b/pkgs/by-name/pr/prs/package.nix
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage rec {
       lgpl3Only # lib
       gpl3Only # everything else
     ];
-    maintainers = with maintainers; [ dotlambda ];
+    maintainers = with maintainers; [ colemickens ];
     mainProgram = "prs";
   };
 }
