From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.10.0 -> 23.11.0
Date: Wed, 02 Apr 2025 09:10:51 +0000
Message-ID: <395425.patch.8778f126d5f1@nixpkgs.nixlore.dev>
In-Reply-To: <395425@nixpkgs.nixlore.dev>
References: <395425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395425/commits/8778f126d5f1391885b46d602008054f82c0278f
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 728c87d2fca9c6b5732e5ecb039578c6169adebd)
---
 pkgs/development/web/nodejs/v23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index 622dd1453c00..0961c33b6c2a 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.10.0";
-  sha256 = "b39e5fbd3debb8318ddea6af3e89b07dafb891421fb7ca99fbe19c99adabe5fd";
+  version = "23.11.0";
+  sha256 = "f2c5db21fc5d3c3d78c7e8823bff770cef0da8078c3b5ac4fa6d17d5a41be99d";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
