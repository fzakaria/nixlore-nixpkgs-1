From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gnucobol: add kiike to maintainers
Date: Thu, 12 Sep 2024 05:21:14 +0000
Message-ID: <341303.patch.621a378cbbea@nixpkgs.nixlore.dev>
In-Reply-To: <341303@nixpkgs.nixlore.dev>
References: <341303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341303/commits/621a378cbbea77fca43c30112a9b2f45bd6d8540
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucobol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index 62c44ad4a9a1..7c698954e5ab 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -141,6 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       ericsagnes
       lovesegfault
       techknowlogick
+      kiike
     ];
     platforms = platforms.all;
   };
