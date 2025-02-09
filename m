From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] watchman: add `meta.mainProgram`
Date: Sun, 09 Feb 2025 10:13:15 +0000
Message-ID: <380584.patch.02a192ceabf4@nixpkgs.nixlore.dev>
In-Reply-To: <380584@nixpkgs.nixlore.dev>
References: <380584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380584/commits/02a192ceabf4b50de3613d79c6624197d0866fbd
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get rid of the complaint from `lib.getExe`.
---
 pkgs/by-name/wa/watchman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 2dc0949a9b3c..7e662f24b40e 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       emily
       techknowlogick
     ];
+    mainProgram = "watchman";
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
