From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radare2: use system zlib; fix darwin
Date: Sun, 05 Jan 2025 16:53:21 +0000
Message-ID: <371184.patch.c0767577ff8a@nixpkgs.nixlore.dev>
In-Reply-To: <371184@nixpkgs.nixlore.dev>
References: <371184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371184/commits/c0767577ff8adda973a7cb4b7407e2e4fe1244ee
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35276f7b352b6f159a2ee4406aea71aae315fa73)
---
 pkgs/development/tools/analysis/radare2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 65389f284515..558b0dcf85ce 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Duse_sys_openssl=true"
     "-Duse_sys_xxhash=true"
     "-Duse_sys_zip=true"
+    "-Duse_sys_zlib=true"
   ];
 
   enableParallelBuilding = true;
