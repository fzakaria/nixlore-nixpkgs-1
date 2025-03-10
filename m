From: "oTheAnalyst" <michaelvcumbo21@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updated hash
Date: Mon, 10 Mar 2025 17:32:14 +0000
Message-ID: <388760.patch.c84a84b649ee@nixpkgs.nixlore.dev>
In-Reply-To: <388760@nixpkgs.nixlore.dev>
References: <388760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388760/commits/c84a84b649eebef0afce1f4058cf78b08f2a63e7
X-GitHub-Login: oTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 7521fb851953..263360104728 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "shadps4-emu";
     repo = "shadPS4";
     rev = "ba1eb298dec48f88431068390232e3978ae07bda";
-    hash = "sha256-52BhGKSUv+9asACNkppxiNm3Gja7r3LcXOIwhQR5ALs=";
+    hash = "sha256-ec7a5412633f68228dab2dc59b5c79ca4be0b1fb";
     fetchSubmodules = true;
   };
 
