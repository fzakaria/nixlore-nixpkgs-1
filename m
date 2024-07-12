From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-touch: 0-unstable-2021-03-19 -> 0-unstable-2024-04-24
Date: Fri, 12 Jul 2024 01:10:00 +0000
Message-ID: <326416.patch.2e5ae55bac0f@nixpkgs.nixlore.dev>
In-Reply-To: <326416@nixpkgs.nixlore.dev>
References: <326416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326416/commits/2e5ae55bac0f2a010fe53c0eb34b317b24477460
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-touch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
index 2c32f563db2d..e96a91a1a021 100644
--- a/pkgs/by-name/wf/wf-touch/package.nix
+++ b/pkgs/by-name/wf/wf-touch/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "wf-touch";
-  version = "0-unstable-2021-03-19";
+  version = "0-unstable-2024-04-24";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wf-touch";
-    rev = "8974eb0f6a65464b63dd03b842795cb441fb6403";
-    hash = "sha256-MjsYeKWL16vMKETtKM5xWXszlYUOEk3ghwYI85Lv4SE=";
+    rev = "caa156921c6be1dff9c2ccd851330c96de7928bf";
+    hash = "sha256-sPFvAtsZhnxFCod3WYzYcz5UqziojDWhWtQBrILLBbo=";
   };
 
   nativeBuildInputs = [
