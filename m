From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python-packages: reference red-commons
Date: Fri, 15 Mar 2024 15:31:45 +0000
Message-ID: <296176.patch.4d87ea94a604@nixpkgs.nixlore.dev>
In-Reply-To: <296176@nixpkgs.nixlore.dev>
References: <296176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296176/commits/4d87ea94a6048bff340eb7bcee604a8df0f987bd
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7066958e5e22..10ec5e358822 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13827,6 +13827,8 @@ self: super: with self; {
 
   red-black-tree-mod = callPackage ../development/python-modules/red-black-tree-mod { };
 
+  red-commons = callPackage ../development/python-modules/red-commons { };
+
   redbaron = callPackage ../development/python-modules/redbaron { };
 
   redis = callPackage ../development/python-modules/redis { };
