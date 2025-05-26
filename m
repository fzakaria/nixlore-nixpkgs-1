From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uxn: 1.0-unstable-2025-05-08 -> 1.0-unstable-2025-05-17
Date: Mon, 26 May 2025 00:36:01 +0000
Message-ID: <410956.patch.da6399e56ec0@nixpkgs.nixlore.dev>
In-Reply-To: <410956@nixpkgs.nixlore.dev>
References: <410956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410956/commits/da6399e56ec03b6126d2637c63e4b7cfa0cac3b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ux/uxn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
index afc1ca510c44..43c87dd85fb3 100644
--- a/pkgs/by-name/ux/uxn/package.nix
+++ b/pkgs/by-name/ux/uxn/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uxn";
-  version = "1.0-unstable-2025-05-08";
+  version = "1.0-unstable-2025-05-17";
 
   src = fetchFromSourcehut {
     owner = "~rabbits";
     repo = "uxn";
-    rev = "bc17707cc81a6d0ce4f9ce8d844ab4197e89f818";
-    hash = "sha256-AQrfyHgsWA6SwCaSPkZI3jni+b5doS3/IormX6AFrPI=";
+    rev = "d609a6eed101d0e69eb9a5516b59cd6b1d31740e";
+    hash = "sha256-0uLMqd/WBDqJgP08qqlmsi+RksSn3Hz0Gz7steqScnA=";
   };
 
   outputs = [
