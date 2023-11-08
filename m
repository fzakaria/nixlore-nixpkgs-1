From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] pkgs/top-level/packages-config.nix: remove `sconsPackages`
Date: Wed, 08 Nov 2023 03:11:55 +0000
Message-ID: <266176.patch.2a92e8492de0@nixpkgs.nixlore.dev>
In-Reply-To: <266176@nixpkgs.nixlore.dev>
References: <266176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266176/commits/2a92e8492de0b70bc4c09efab8a5664e63430472
X-GitHub-Login: rwaweber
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
