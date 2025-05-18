From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: 24.0.1 -> 24.0.2
Date: Sun, 18 May 2025 21:14:00 +0000
Message-ID: <408500.patch.ae316829e9f6@nixpkgs.nixlore.dev>
In-Reply-To: <408500@nixpkgs.nixlore.dev>
References: <408500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408500/commits/ae316829e9f632b6d0a853010b8e23482d9d23a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07f722d0a7927dfa4b16bd9cf7584774e4347587)
---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 7d65f2d10c94..8c45cad0e626 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -17,8 +17,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "24.0.1";
-  sha256 = "70271026971808409a7ed6444360d5fe3ef4146c1ca53f2ca290c60d214be84e";
+  version = "24.0.2";
+  sha256 = "1597075afc06e5c6145d0bfbd77e2072c2ec0ab71ac4950cf008b2641374cd71";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
