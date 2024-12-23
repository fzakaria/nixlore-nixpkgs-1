From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cordless: maintainers: drop colemickens
Date: Mon, 23 Dec 2024 19:01:39 +0000
Message-ID: <367728.patch.df8686b017d7@nixpkgs.nixlore.dev>
In-Reply-To: <367728@nixpkgs.nixlore.dev>
References: <367728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367728/commits/df8686b017d73ccade83d46463ddc906ecaf9c5a
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cordless/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cordless/package.nix b/pkgs/by-name/co/cordless/package.nix
index af2729c9db6b..f58b6752ea63 100644
--- a/pkgs/by-name/co/cordless/package.nix
+++ b/pkgs/by-name/co/cordless/package.nix
@@ -24,6 +24,6 @@ buildGoModule rec {
     description = "Discord terminal client";
     mainProgram = "cordless";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ colemickens ];
+    maintainers = with maintainers; [ ];
   };
 }
