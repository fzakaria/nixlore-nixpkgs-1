From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-anywhere: add myself as a maintainer
Date: Sat, 01 Mar 2025 19:11:20 +0000
Message-ID: <386172.patch.609b4f76c165@nixpkgs.nixlore.dev>
In-Reply-To: <386172@nixpkgs.nixlore.dev>
References: <386172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386172/commits/609b4f76c1655cdcdd1438997caad2fcd6b27ab4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf19c36d1bd1024789bba19be23b4398dd84808d)
---
 pkgs/by-name/ni/nixos-anywhere/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixos-anywhere/package.nix b/pkgs/by-name/ni/nixos-anywhere/package.nix
index f440abf148c6..d00a5ea39b54 100644
--- a/pkgs/by-name/ni/nixos-anywhere/package.nix
+++ b/pkgs/by-name/ni/nixos-anywhere/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       maintainers.mic92
       maintainers.lassulus
       maintainers.phaer
+      maintainers.Enzime
     ];
   };
 })
