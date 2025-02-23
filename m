From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nodejs_20: 20.18.1 -> 20.18.2
Date: Sun, 23 Feb 2025 15:58:02 +0000
Message-ID: <384543.patch.338dc372dd4a@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/338dc372dd4a5b5516025ce9469b8c7c6b136eb1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0be1c4a91b883367b9e2659a2172b5761f7e3296)
---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index b0afedff7f98..8cc82cea4e40 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -18,8 +18,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "20.18.1";
-  sha256 = "91df43f8ab6c3f7be81522d73313dbdd5634bbca228ef0e6d9369fe0ab8cccd0";
+  version = "20.18.2";
+  sha256 = "69bf81b70f3a95ae0763459f02860c282d7e3a47567c8afaf126cc778176a882";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
