From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Change var name libForQt6->qt6
Date: Sun, 22 Dec 2024 16:28:18 +0000
Message-ID: <367400.patch.05c24f064bfc@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/05c24f064bfc33989944a0e6cbffa75940614e9a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d55657149f5..db14759259d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2094,7 +2094,7 @@ with pkgs;
     '';
   });
 
-  calamares = libsForQt6.callPackage ../tools/misc/calamares {
+  calamares = qt6.callPackage ../tools/misc/calamares {
     python = python3;
     boost = boost.override { enablePython = true; python = python3; };
   };
