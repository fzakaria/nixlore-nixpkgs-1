From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] wallet-engine: update patches
Date: Mon, 30 Nov 2026 02:27:35 +0000
Message-ID: <595331.patch.3dc51bf161fa@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/3dc51bf161fabde102cdd7a9388f0ceb24211f0b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallet-engine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wallet-engine/package.nix b/pkgs/by-name/wa/wallet-engine/package.nix
index 79102c6c129d..2022f5103ab5 100644
--- a/pkgs/by-name/wa/wallet-engine/package.nix
+++ b/pkgs/by-name/wa/wallet-engine/package.nix
@@ -23,8 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   patches = [
     (fetchpatch2 {
-      url = "https://github.com/desktop-app/patches/raw/aec474953ff7ee9b6e4cd9b8658288ea86d124f3/wallet-engine.patch";
-      hash = "sha256-uBkMl6P3v8RrLFuEtv6er4LmQB9CwMc8DWBjOJQEkIo=";
+      url = "https://github.com/desktop-app/patches/raw/75138602fbfd1bd00e123767960657e84c8b13d4/wallet-engine.patch";
+      hash = "sha256-1fou+1q4sBqdYSFGH+A8XXi6H0oZfJb7k9F4bR47iJw=";
     })
   ];
 
