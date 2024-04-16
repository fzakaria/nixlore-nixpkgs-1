From: "jhart" <services.jhart@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix top-level all-packages.nix
Date: Tue, 16 Apr 2024 19:24:13 +0000
Message-ID: <304612.patch.7f508d96936e@nixpkgs.nixlore.dev>
In-Reply-To: <304612@nixpkgs.nixlore.dev>
References: <304612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304612/commits/7f508d96936e30b3e0896597b5dcf7c293bb9037
X-GitHub-Login: jhartma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25410cd5bca5..21c907aab72a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29917,8 +29917,6 @@ with pkgs;
 
   azpainter = callPackage ../applications/graphics/azpainter { };
 
-  ballista = callPackage ../by-name/ba/ballista/package.nix { };
-
   bambootracker = libsForQt5.callPackage ../applications/audio/bambootracker {
     stdenv = if stdenv.hostPlatform.isDarwin then
       darwin.apple_sdk_11_0.stdenv
