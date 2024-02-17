From: "pca006132" <john.lck40@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bolt_17: init at 17.0.6
Date: Sat, 17 Feb 2024 18:17:04 +0000
Message-ID: <289587.patch.bb53085dc689@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587/commits/bb53085dc689031bbc62b82a1130ee74f41089eb
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a2eb37fa0ca..1d66f775e9ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15416,6 +15416,8 @@ with pkgs;
     gmp-static = gmp.override { withStatic = true; };
   };
 
+  bolt_17 = llvmPackages_17.bolt;
+
   bun = callPackage ../development/web/bun { };
 
   cakelisp = callPackage ../development/compilers/cakelisp { };
