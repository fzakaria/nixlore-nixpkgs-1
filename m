From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-slim_20: 20.18.1 -> 20.18.2
Date: Mon, 27 Jan 2025 10:51:16 +0000
Message-ID: <377280.patch.d34c4c4eebf0@nixpkgs.nixlore.dev>
In-Reply-To: <377280@nixpkgs.nixlore.dev>
References: <377280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377280/commits/d34c4c4eebf0833edf188ad7faaea2edf18d89ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index b0afedff7f98..e442dbefe529 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -18,8 +18,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "20.18.1";
-  sha256 = "91df43f8ab6c3f7be81522d73313dbdd5634bbca228ef0e6d9369fe0ab8cccd0";
+  version = "20.18.2";
+  sha256 = "10m8fs0pgk16y7x8lz2n8wx7wb981j3057s5cc3sx59s1yvq3gv9";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
