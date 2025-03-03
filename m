From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_18: 18.20.6 -> 18.20.7
Date: Mon, 03 Mar 2025 05:44:17 +0000
Message-ID: <386600.patch.6cc33d76f0aa@nixpkgs.nixlore.dev>
In-Reply-To: <386600@nixpkgs.nixlore.dev>
References: <386600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386600/commits/6cc33d76f0aa086dc39535defe09d090222571fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab7885f1ef92fedc51c2aaeea9f49ef6cdbd33c0)
---
 pkgs/development/web/nodejs/v18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 8bb6d54d1943..8606097ccfc2 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -19,8 +19,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "18.20.6";
-  sha256 = "c669b48b632fa6797d4f5fa7bbd2b476ec961120957864402226cc9fd8ebbc0e";
+  version = "18.20.7";
+  sha256 = "9a89659fad80c1b6da33d29f43f5865483ccb1952ddad434ee22f8193607277f";
   patches = [
     ./configure-emulator-node18.patch
     ./configure-armv6-vfpv2.patch
