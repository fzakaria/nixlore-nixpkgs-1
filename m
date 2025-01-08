From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbenv: 1.3.0 -> 1.3.2
Date: Wed, 08 Jan 2025 03:32:47 +0000
Message-ID: <372022.patch.88625c794b7d@nixpkgs.nixlore.dev>
In-Reply-To: <372022@nixpkgs.nixlore.dev>
References: <372022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372022/commits/88625c794b7dd1e589a9b15ba1bba97a72c9f0a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rb/rbenv/package.nix b/pkgs/by-name/rb/rbenv/package.nix
index 1e69e874f573..5d4f6928b373 100644
--- a/pkgs/by-name/rb/rbenv/package.nix
+++ b/pkgs/by-name/rb/rbenv/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rbenv";
-  version = "1.3.0";
+  version = "1.3.2";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rbenv";
     repo = "rbenv";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-AO0z9QtCGHwUr2ji28sbvQmCBDIfjAqbiac+HTH3N7Q=";
+    sha256 = "sha256-vkwYl+cV5laDfevAHfju5G+STA3Y+wcMBtW1NWzJ4po=";
   };
 
   postPatch = ''
