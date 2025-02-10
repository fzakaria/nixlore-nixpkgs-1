From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sasquatch: 4.5.1-4 -> 4.5.1-5
Date: Mon, 10 Feb 2025 16:33:03 +0000
Message-ID: <380932.patch.b6193ee894fa@nixpkgs.nixlore.dev>
In-Reply-To: <380932@nixpkgs.nixlore.dev>
References: <380932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380932/commits/b6193ee894fa449b89352b2f5c73606b959f4ac1
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sasquatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
index 4b00a24e4e0d..66c845e9d6ce 100644
--- a/pkgs/by-name/sa/sasquatch/package.nix
+++ b/pkgs/by-name/sa/sasquatch/package.nix
@@ -15,13 +15,13 @@
 let
   drv = stdenv.mkDerivation (finalAttrs: {
     pname = "sasquatch";
-    version = "4.5.1-4";
+    version = "4.5.1-5";
 
     src = fetchFromGitHub {
       owner = "onekey-sec";
       repo = "sasquatch";
       rev = "sasquatch-v${finalAttrs.version}";
-      hash = "sha256-0itva+j5WMKvueiUaO253UQ1S6W29xgtFvV4i3yvMtU=";
+      hash = "sha256-4Mltt0yFt4oh9hsrHL8/ch5n7nZYiXIJ1UgLktPvlKQ=";
     };
 
     patches = lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
