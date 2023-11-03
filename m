From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/packages-config.nix: remove `sconsPackages`
Date: Fri, 03 Nov 2023 16:29:16 +0000
Message-ID: <265262.patch.0f2b80390402@nixpkgs.nixlore.dev>
In-Reply-To: <265262@nixpkgs.nixlore.dev>
References: <265262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265262/commits/0f2b803904021399e3c32cbe14b2efe849a392a6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow 4411614 "all-packages.nix: remove whitespaces" and remove now
removed package set.
---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 79be645162ea..b1c436d1ccf2 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -20,7 +20,6 @@
       quicklispPackagesSBCL
       rPackages
       roundcubePlugins
-      sconsPackages
       sourceHanPackages
       steamPackages
       ut2004Packages
