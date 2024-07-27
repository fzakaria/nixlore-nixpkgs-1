From: "Manuel Sanchez Pinar" <aomanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 0.8.2 -> 0.8.4
Date: Sat, 27 Jul 2024 10:17:45 +0000
Message-ID: <330374.patch.ac10b9b20cb9@nixpkgs.nixlore.dev>
In-Reply-To: <330374@nixpkgs.nixlore.dev>
References: <330374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330374/commits/ac10b9b20cb97c4b0af0ce24dc9ae16bc5dac23d
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index dd0c3a310641..e2697e4bc70b 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "silverbullet";
-  version = "0.8.2";
+  version = "0.8.4";
 
   src = fetchurl {
     url = "https://github.com/silverbulletmd/silverbullet/releases/download/${finalAttrs.version}/silverbullet.js";
-    hash = "sha256-Y2WhxgiLJLMqwUK8KuNbuGbKfz5XOfD4Z1zxFqrAI1U=";
+    hash = "sha256-lekn5WzOqPqWDos/h62WuQQrlDCM2NBOr3Qlm13o8PY=";
   };
 
   dontUnpack = true;
