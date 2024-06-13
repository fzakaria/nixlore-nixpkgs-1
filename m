From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] lib25519: remove openssl unneeded variable
Date: Thu, 13 Jun 2024 17:37:42 +0000
Message-ID: <319618.patch.8805bb5d530e@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/8805bb5d530e4a07af81d13060308c2b9e77f720
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 28c8e9e56ff9..47b39baedecd 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   python3,
-  openssl,
   fetchzip,
   librandombytes,
   libcpucycles,
