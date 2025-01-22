From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_18: 18.20.5 -> 18.20.6
Date: Wed, 22 Jan 2025 10:43:49 +0000
Message-ID: <375784.patch.fd52030e3b68@nixpkgs.nixlore.dev>
In-Reply-To: <375784@nixpkgs.nixlore.dev>
References: <375784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375784/commits/fd52030e3b68848e299f6c3e319f616377e686ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 161f46b56867dc03755e22f1a61123f07b68c69d)
---
 pkgs/development/web/nodejs/v18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index a67a1538f83e..8bb6d54d1943 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -19,8 +19,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "18.20.5";
-  sha256 = "76037b9bad0ab9396349282dbfcec1b872ff7bd8c8d698853bebd982940858bf";
+  version = "18.20.6";
+  sha256 = "c669b48b632fa6797d4f5fa7bbd2b476ec961120957864402226cc9fd8ebbc0e";
   patches = [
     ./configure-emulator-node18.patch
     ./configure-armv6-vfpv2.patch
