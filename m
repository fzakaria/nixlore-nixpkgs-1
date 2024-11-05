From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaresolverr: mark as broken
Date: Tue, 05 Nov 2024 18:38:10 +0000
Message-ID: <353885.patch.e238f91c60da@nixpkgs.nixlore.dev>
In-Reply-To: <353885@nixpkgs.nixlore.dev>
References: <353885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353885/commits/e238f91c60da631d0e9481488d5aa7120722da31
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/332776.
---
 pkgs/by-name/fl/flaresolverr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index ef1bb7f224ae..85b2d93857c1 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -79,5 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flaresolverr";
     maintainers = with maintainers; [ paveloom ];
     inherit (undetected-chromedriver.meta) platforms;
+    # See https://github.com/NixOS/nixpkgs/issues/332776
+    broken = true;
   };
 })
