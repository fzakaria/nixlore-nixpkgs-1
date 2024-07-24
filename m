From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] av1an-unwrapped: 0.4.2 -> latest
Date: Wed, 24 Jul 2024 15:28:48 +0000
Message-ID: <329684.patch.56637f7ebcaa@nixpkgs.nixlore.dev>
In-Reply-To: <329684@nixpkgs.nixlore.dev>
References: <329684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329684/commits/56637f7ebcaad8b2a2c3340f7113f348f4116f8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index df9364d17e1d..fec3bbf433a1 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -12,16 +12,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "av1an-unwrapped";
-  version = "0.4.2";
+  version = "latest";
 
   src = fetchFromGitHub {
     owner = "master-of-zen";
     repo = "av1an";
     rev = version;
-    hash = "sha256-A4/1UdM8N5CHP44PBNB+ZH2Gcl84rcpUBwQRSnubBGc=";
+    hash = "sha256-fZWgN3HOZXsRLCFcLkeRcHNj3fOiTosiC91jAK5xm30=";
   };
 
-  cargoHash = "sha256-ahoiCAUREtXgXLNrWVQ2Gc65bWMo4pIJXP9xjnQAlaI=";
+  cargoHash = "sha256-w/APCWJou8vszSV1+d+QMsKpni7/CpSIH/8tPPwjJXE=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
