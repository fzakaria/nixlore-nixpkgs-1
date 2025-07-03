From: "Phileas Lebada" <gitpl@woerm.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-kbptr: 0.3.0 -> 0.4.0
Date: Thu, 03 Jul 2025 18:05:25 +0000
Message-ID: <422170.patch.d821bc7a52bb@nixpkgs.nixlore.dev>
In-Reply-To: <422170@nixpkgs.nixlore.dev>
References: <422170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422170/commits/d821bc7a52bb58138671e0fc6c521224f59c6b96
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-kbptr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
index 72c82c5b78c6..dd52dfcb01df 100644
--- a/pkgs/by-name/wl/wl-kbptr/package.nix
+++ b/pkgs/by-name/wl/wl-kbptr/package.nix
@@ -16,7 +16,7 @@
 }:
 let
   pname = "wl-kbptr";
-  version = "0.3.0";
+  version = "0.4.0";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "moverest";
     repo = "wl-kbptr";
     tag = "v${version}";
-    hash = "sha256-T7vxD5FW6Hjqc6io7Hypr6iJRM32KggQVMOGsy2Lg4Q=";
+    hash = "sha256-4ZxiRlIcVpYT9AzMguqzuZ5p7lZbH/m7ZX839tsCgMU=";
   };
 
   depsBuildBuild = [ pkg-config ];
