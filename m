From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] tbb: 2020_3 -> 2021_11
Date: Mon, 24 Mar 2025 10:34:58 +0000
Message-ID: <392675.patch.f643751377f3@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/f643751377f360c493bdd4be7ac56f348737d6a2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1319f5d2667..fabe63164648 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6652,7 +6652,7 @@ with pkgs;
   tbb_2021_11 = callPackage ../development/libraries/tbb { };
   tbb_2022_0 = callPackage ../development/libraries/tbb/2022_0.nix { };
   # many packages still fail with latest version
-  tbb = tbb_2020_3;
+  tbb = tbb_2021_11;
 
   terra = callPackage ../development/compilers/terra {
     inherit (darwin) libobjc;
