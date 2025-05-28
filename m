From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-sieve: 0.10-unstable-2025-05-06 -> 0.10
Date: Wed, 28 May 2025 05:38:58 +0000
Message-ID: <411645.patch.71f773a7f52b@nixpkgs.nixlore.dev>
In-Reply-To: <411645@nixpkgs.nixlore.dev>
References: <411645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411645/commits/71f773a7f52ba4564c9a3b7cb0ba5c850550906f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check-sieve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
index ac76b9a90868..298077ac3402 100644
--- a/pkgs/by-name/ch/check-sieve/package.nix
+++ b/pkgs/by-name/ch/check-sieve/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "check-sieve";
-  version = "0.10-unstable-2025-05-06";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "dburkart";
     repo = "check-sieve";
-    rev = "794c2b116078af59fa8b7bf7a00450f8de0f06de";
-    hash = "sha256-jml+G253cqYco9vKXwI8LW7w/mN74lMthCzlRXl+SWc=";
+    rev = "check-sieve-0.10";
+    hash = "sha256-UMtkiyRGX+/lL7a+c+iZHUJhg0nb4+puSPzM5W71F9o=";
   };
 
   nativeBuildInputs = [
