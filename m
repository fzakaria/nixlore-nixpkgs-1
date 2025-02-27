From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lunatask: 2.0.16 -> 2.0.18
Date: Thu, 27 Feb 2025 19:23:46 +0000
Message-ID: <385622.patch.9827540d36ca@nixpkgs.nixlore.dev>
In-Reply-To: <385622@nixpkgs.nixlore.dev>
References: <385622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385622/commits/9827540d36ca022d305c85ebdd54eeb56be5caa7
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunatask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
index 6f85766f53c0..5744f6862267 100644
--- a/pkgs/by-name/lu/lunatask/package.nix
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -6,12 +6,12 @@
 }:
 
 let
-  version = "2.0.16";
+  version = "2.0.18";
   pname = "lunatask";
 
   src = fetchurl {
     url = "https://github.com/lunatask/lunatask/releases/download/v${version}/Lunatask-${version}.AppImage";
-    hash = "sha256-W2QeESOPThKgNTWfNWd/N2CHcHZW6fb1KRMu3ZrQGZQ=";
+    hash = "sha256-tBkJGB6sKDXzgmt4wTVRVboIbeRK75XK1MJxov6WJio=";
   };
 
   appimageContents = appimageTools.extract {
