From: "Toaster" <104159340+Meliketoaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/by-name/se/sesh/package.nix
Date: Sat, 10 Feb 2024 18:41:42 +0000
Message-ID: <287838.patch.ba695f9ebfd5@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/ba695f9ebfd5c3ea6c70754d7425f9a356f4796c
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ligthiago <142721811+Ligthiago@users.noreply.github.com>
---
 pkgs/by-name/se/sesh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index d09c929bf5d3..ad0635ce9eb9 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -20,5 +20,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ Meliketoaste ];
     mainProgram = "sesh";
   };
-
 }
