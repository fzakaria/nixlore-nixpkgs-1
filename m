From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperlink: add myself as maintainer
Date: Fri, 25 Oct 2024 17:39:59 +0000
Message-ID: <351237.patch.391ba2d1283e@nixpkgs.nixlore.dev>
In-Reply-To: <351237@nixpkgs.nixlore.dev>
References: <351237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351237/commits/391ba2d1283e52f88605a71feeea226c38fe5f1c
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperlink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyperlink/package.nix b/pkgs/by-name/hy/hyperlink/package.nix
index 8f89a0081062..f5690dfa8a1d 100644
--- a/pkgs/by-name/hy/hyperlink/package.nix
+++ b/pkgs/by-name/hy/hyperlink/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
     description = "Very fast link checker for CI";
     homepage = "https://github.com/untitaker/hyperlink";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ samueltardieu ];
     mainProgram = "hyperlink";
   };
 }
