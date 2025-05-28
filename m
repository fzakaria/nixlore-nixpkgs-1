From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] avalanchego: use go 1.23
Date: Wed, 28 May 2025 16:57:56 +0000
Message-ID: <411802.patch.67ed0d116b52@nixpkgs.nixlore.dev>
In-Reply-To: <411802@nixpkgs.nixlore.dev>
References: <411802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411802/commits/67ed0d116b527ad7c8205bbc677452b2548b3264
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 0a29341d66f8..2aca48c2cbc5 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -1,12 +1,12 @@
 {
-  buildGoModule,
+  buildGo123Module,
   fetchFromGitHub,
   lib,
   nix-update-script,
   stdenv,
 }:
 
-buildGoModule rec {
+buildGo123Module rec {
   pname = "avalanchego";
   version = "1.12.1";
 
