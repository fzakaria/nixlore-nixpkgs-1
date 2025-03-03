From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmserve: 1.2.0 -> 1.2.1
Date: Mon, 03 Mar 2025 19:07:06 +0000
Message-ID: <386807.patch.5c0f6f6456c6@nixpkgs.nixlore.dev>
In-Reply-To: <386807@nixpkgs.nixlore.dev>
References: <386807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386807/commits/5c0f6f6456c67d569ba5cf370de225d43804d3be
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/hajimehoshi/wasmserve/releases/tag/v1.2.1
---
 pkgs/by-name/wa/wasmserve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasmserve/package.nix b/pkgs/by-name/wa/wasmserve/package.nix
index 9e641f9fe1cf..fbdbd76a8fd6 100644
--- a/pkgs/by-name/wa/wasmserve/package.nix
+++ b/pkgs/by-name/wa/wasmserve/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "wasmserve";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "hajimehoshi";
     repo = "wasmserve";
     rev = "v${version}";
-    hash = "sha256-k8g5ZCMm0xek+rToq9azE7mOUHU5eF8PxgBcXs6LrJk=";
+    hash = "sha256-sj2PPCuvh2RkQq5rAPQZdr96a8FG7RL5RCzWBDt2TeI=";
   };
 
   vendorHash = null;
