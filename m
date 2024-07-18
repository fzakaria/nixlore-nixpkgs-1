From: "Manuel Sanchez Pinar" <aomanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 0.8.1 -> 0.8.2
Date: Thu, 18 Jul 2024 16:08:26 +0000
Message-ID: <328214.patch.770002a92ea1@nixpkgs.nixlore.dev>
In-Reply-To: <328214@nixpkgs.nixlore.dev>
References: <328214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328214/commits/770002a92ea1805bf2eaf271c0087b39ad4cae82
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 22b00242b83c..dd0c3a310641 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "silverbullet";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchurl {
     url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet.js";
-    hash = "sha256-aofO1IBjxew9r2hC1uEyLYSZrVUoGo4Y7igKbaxs2G0=";
+    hash = "sha256-Y2WhxgiLJLMqwUK8KuNbuGbKfz5XOfD4Z1zxFqrAI1U=";
   };
 
   dontUnpack = true;
