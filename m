From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-sieve: 0.10 -> 0.10-unstable-2025-05-06
Date: Wed, 07 May 2025 03:03:21 +0000
Message-ID: <404823.patch.b9f3ecd32967@nixpkgs.nixlore.dev>
In-Reply-To: <404823@nixpkgs.nixlore.dev>
References: <404823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404823/commits/b9f3ecd3296748fb5bdf1bb2486780dcf1303987
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping to latest unstable for dovecot extension support.
---
 pkgs/by-name/ch/check-sieve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
index 626d10774ac1..ac76b9a90868 100644
--- a/pkgs/by-name/ch/check-sieve/package.nix
+++ b/pkgs/by-name/ch/check-sieve/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "check-sieve";
-  version = "0.10";
+  version = "0.10-unstable-2025-05-06";
 
   src = fetchFromGitHub {
     owner = "dburkart";
     repo = "check-sieve";
-    tag = "check-sieve-${version}";
-    hash = "sha256-UMtkiyRGX+/lL7a+c+iZHUJhg0nb4+puSPzM5W71F9o=";
+    rev = "794c2b116078af59fa8b7bf7a00450f8de0f06de";
+    hash = "sha256-jml+G253cqYco9vKXwI8LW7w/mN74lMthCzlRXl+SWc=";
   };
 
   nativeBuildInputs = [
