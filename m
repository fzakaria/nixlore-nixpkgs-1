From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.11.0 -> 23.11.1
Date: Wed, 14 May 2025 21:51:38 +0000
Message-ID: <407181.patch.5476e0dadc64@nixpkgs.nixlore.dev>
In-Reply-To: <407181@nixpkgs.nixlore.dev>
References: <407181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407181/commits/5476e0dadc642c23ada8202a49230858a26e39e0
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index 185cbebb544c..5b089d41ef01 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.11.0";
-  sha256 = "f2c5db21fc5d3c3d78c7e8823bff770cef0da8078c3b5ac4fa6d17d5a41be99d";
+  version = "23.11.1";
+  sha256 = "aef6c67395c328376b665bceefc9d17a06a2961f9a92b93019dff39854d5b2ef";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
