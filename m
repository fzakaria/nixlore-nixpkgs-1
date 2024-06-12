From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluxcd: add superherointj as maintainer
Date: Wed, 12 Jun 2024 22:37:40 +0000
Message-ID: <319405.patch.380fa361709e@nixpkgs.nixlore.dev>
In-Reply-To: <319405@nixpkgs.nixlore.dev>
References: <319405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319405/commits/380fa361709e82a81b049d640ea80ac397d84f68
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
index c63310bee4f3..712f075459b6 100644
--- a/pkgs/by-name/fl/fluxcd/package.nix
+++ b/pkgs/by-name/fl/fluxcd/package.nix
@@ -81,6 +81,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       bryanasdev000
       jlesquembre
+      superherointj
     ];
     mainProgram = "flux";
   };
