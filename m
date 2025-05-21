From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: 24.0.2 -> 24.1.0
Date: Wed, 21 May 2025 20:44:57 +0000
Message-ID: <409544.patch.ea776c1eb096@nixpkgs.nixlore.dev>
In-Reply-To: <409544@nixpkgs.nixlore.dev>
References: <409544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409544/commits/ea776c1eb0966d561c96f06dcb6d338d4ec86094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4869aace4b72ee0b035c406719a8af90a9c0b1c)
---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 8c45cad0e626..253b764824ff 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -17,8 +17,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "24.0.2";
-  sha256 = "1597075afc06e5c6145d0bfbd77e2072c2ec0ab71ac4950cf008b2641374cd71";
+  version = "24.1.0";
+  sha256 = "c8171b2aeccb28c8c5347f273a25adae172fb2a65bc8c975bc22ec58949d0eaf";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
