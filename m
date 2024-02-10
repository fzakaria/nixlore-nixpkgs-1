From: "Toaster" <104159340+Meliketoaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/by-name/se/sesh/package.nix
Date: Sat, 10 Feb 2024 18:41:41 +0000
Message-ID: <287838.patch.4de190529d37@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/4de190529d37780f92a520a3592806277bf4578d
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ligthiago <142721811+Ligthiago@users.noreply.github.com>
---
 pkgs/by-name/se/sesh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bf8baadcd9ba..d09c929bf5d3 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -18,6 +18,7 @@ buildGoModule rec {
     homepage = "https://github.com/joshmedeski/sesh";
     license = licenses.mit;
     maintainers = with maintainers; [ Meliketoaste ];
+    mainProgram = "sesh";
   };
 
 }
