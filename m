From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] julia-stable{,-bin}: use julia_111{,-bin}
Date: Tue, 08 Oct 2024 22:33:52 +0000
Message-ID: <347361.patch.27b4d5291fac@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/27b4d5291fac22a71bf72409fed29c0d0c4c9ad2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac9891c0bc50..cdf5857dd1f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15186,11 +15186,11 @@ with pkgs;
     julia_111;
 
   julia-lts = julia_110-bin;
-  julia-stable = julia_110;
+  julia-stable = julia_111;
   julia = julia-stable;
 
   julia-lts-bin = julia_110-bin;
-  julia-stable-bin = julia_110-bin;
+  julia-stable-bin = julia_111-bin;
   julia-bin = julia-stable-bin;
 
   kind2 = darwin.apple_sdk_11_0.callPackage ../development/compilers/kind2 { };
