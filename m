From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 03:23:09 +0000
Message-ID: <406336.patch.f21545387a8f@nixpkgs.nixlore.dev>
In-Reply-To: <406336@nixpkgs.nixlore.dev>
References: <406336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406336/commits/f21545387a8ff8cd2feb0be29233b778c831680a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs just fine.

(cherry picked from commit fa417a2bc0a18d2bd859a87c973f228d9491c61a)
---
 pkgs/by-name/st/sta/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/st/sta/package.nix b/pkgs/by-name/st/sta/package.nix
index 64cbc1d4745a..c7487086bef6 100644
--- a/pkgs/by-name/st/sta/package.nix
+++ b/pkgs/by-name/st/sta/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/simonccarter/sta";
     maintainers = [ ];
     platforms = platforms.all;
-    badPlatforms = platforms.darwin;
     mainProgram = "sta";
   };
 }
