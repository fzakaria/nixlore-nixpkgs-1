From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t-rex: mark broken
Date: Wed, 13 Nov 2024 17:07:01 +0000
Message-ID: <355707.patch.df57127af599@nixpkgs.nixlore.dev>
In-Reply-To: <355707@nixpkgs.nixlore.dev>
References: <355707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355707/commits/df57127af599fb370b1543ead689944d346ed26c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/355705
---
 pkgs/by-name/t-/t-rex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/t-/t-rex/package.nix b/pkgs/by-name/t-/t-rex/package.nix
index 7c92e49182dd..f85cec9bc62a 100644
--- a/pkgs/by-name/t-/t-rex/package.nix
+++ b/pkgs/by-name/t-/t-rex/package.nix
@@ -26,5 +26,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = teams.geospatial.members;
     mainProgram = "t_rex";
     platforms = platforms.unix;
+    broken = true; # At 2024-11-13
+                   # https://github.com/NixOS/nixpkgs/issues/355705
   };
 }
