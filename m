From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] vintagestory: 1.20.11 -> 1.20.12
Date: Sat, 07 Jun 2025 21:10:29 +0000
Message-ID: <414847.patch.c09adca78b0a@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847/commits/c09adca78b0af13a343263d577b54e0525a4c07f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index a875aaa752b1..833c0d51e67c 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.11";
+  version = "1.20.12";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-IOreg6j/jLhOK8jm2AgSnYQrql5R6QxsshvPs8OUcQA=";
+    hash = "sha256-h6YXEZoVVV9IuKkgtK9Z3NTvJogVNHmXdAcKxwfvqcE=";
   };
 
   nativeBuildInputs = [
