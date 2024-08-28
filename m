From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ijq: 1.1.1 -> 1.1.2
Date: Wed, 28 Aug 2024 15:52:21 +0000
Message-ID: <337963.patch.0e81bad0a3bd@nixpkgs.nixlore.dev>
In-Reply-To: <337963@nixpkgs.nixlore.dev>
References: <337963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337963/commits/0e81bad0a3bd6bea35f019fde72d57085887c60f
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.sr.ht/~gpanders/ijq/refs/v1.1.2
---
 pkgs/by-name/ij/ijq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index b9f9680608f9..7a4486a3c997 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "ijq";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromSourcehut {
     owner = "~gpanders";
     repo = "ijq";
     rev = "v${version}";
-    hash = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
+    hash = "sha256-7vG9T+gC6HeSGwFDf3m7nM0hBz32n6ATiM30AKNC1Og=";
   };
 
   vendorHash = "sha256-zRa8MPWFvcoVm+LstbSAl1VY3oWMujZPjWS/ti1VXjE=";
