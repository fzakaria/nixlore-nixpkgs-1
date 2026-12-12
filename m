From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nemo-python: 6.8.1 -> 6.8.2
Date: Sat, 12 Dec 2026 15:42:09 +0000
Message-ID: <601406.patch.a21ffa9270e9@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/a21ffa9270e9310bde40a7e1f2ff0713f2475f49
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo-extensions/compare/6.8.1...6.8.2
---
 pkgs/by-name/ne/nemo-python/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-python/package.nix b/pkgs/by-name/ne/nemo-python/package.nix
index 700abd6eb0ae..46ace3efa6dc 100644
--- a/pkgs/by-name/ne/nemo-python/package.nix
+++ b/pkgs/by-name/ne/nemo-python/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-python";
-  version = "6.8.1";
+  version = "6.8.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
     rev = finalAttrs.version;
-    hash = "sha256-IDhgOwO4gCC/Wfi++qac7XDFW1qFdHvhOIWXraGojWg=";
+    hash = "sha256-CZwBv+YaYnGZU9uvyOQsXUuoW+D/KQjbLTPBh29b5UQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-python";
