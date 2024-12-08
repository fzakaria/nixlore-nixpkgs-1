From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdk-sdk: 0.30.0 -> 0.30.1
Date: Sun, 08 Dec 2024 16:37:47 +0000
Message-ID: <363278.patch.659a6657a4a2@nixpkgs.nixlore.dev>
In-Reply-To: <363278@nixpkgs.nixlore.dev>
References: <363278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363278/commits/659a6657a4a2fa6f69ebdd0f338d9b677d68a585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index ae41f07525a6..fa76066e45ed 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mdk-sdk";
-  version = "0.30.0";
+  version = "0.30.1";
 
   src = fetchurl {
     url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${version}/mdk-sdk-linux-x64.tar.xz";
-    hash = "sha256-dZ6KS3BlJAEOifGgXKBn1jgWTp3x82xJxk8qdXyJTeg=";
+    hash = "sha256-6FXv/RzeLyk9EXALYOqmyn5fJ2gNr+K0E6IXFV6+/R0=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
