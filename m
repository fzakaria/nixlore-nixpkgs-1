From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] swtpm: 0.10.1-unstable-2026-05-21 -> 0.10.2-unstable-2026-12-04
Date: Thu, 10 Dec 2026 21:06:07 +0000
Message-ID: <600497.patch.95261ab60d28@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/95261ab60d28d47ec4f971bd435a76f6469b82ce
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210607.aSzjmckKt0OKwX9rhAIP1mA_uagPu67y0Tkhk5iLNLg@z>

diff: https://github.com/stefanberger/swtpm/compare/89a67f3d4070887a1ab86ca641f8da13529c54b7...90bf06667ef5de2446da604c08a8baa93f8824ed
---
 pkgs/by-name/sw/swtpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index 054b7860d3d2..ecd1572b9232 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swtpm";
-  version = "0.10.1-unstable-2026-05-21"; # fuse3 support, switch to openssl
+  version = "0.10.2-unstable-2026-12-04"; # fuse3 support, switch to openssl
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "swtpm";
-    rev = "89a67f3d4070887a1ab86ca641f8da13529c54b7";
-    hash = "sha256-ebVfzKloJGmiaguxtcPC/MUuOQYzxIZDdi/0oEGXJ64=";
+    rev = "90bf06667ef5de2446da604c08a8baa93f8824ed";
+    hash = "sha256-5DeOZRIDvjhdP9d/7Ttp1sdYqxwQ03srswhAtC8A2gM=";
   };
 
   nativeBuildInputs = [
