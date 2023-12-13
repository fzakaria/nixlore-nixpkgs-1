From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: Remove address
Date: Wed, 13 Dec 2023 16:10:07 +0000
Message-ID: <274007.patch.ab382f47ef1b@nixpkgs.nixlore.dev>
In-Reply-To: <274007@nixpkgs.nixlore.dev>
References: <274007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274007/commits/ab382f47ef1ba99449bf6e07a31108e22871fa63
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not include people's addresses in the repo.
---
 pkgs/applications/video/davinci-resolve/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 5b44ddc042a3..334e52e4ddfe 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -82,7 +82,6 @@ let
             "email" = "someone@nixos.org";
             "phone" = "+31 71 452 5670";
             "country" = "nl";
-            "street" = "Hogeweide 346";
             "state" = "Province of Utrecht";
             "city" = "Utrecht";
             "product" = PRODUCT;
