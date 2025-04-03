From: "Konstantin Shabanov" <mail@etehtsea.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocserv: add otp support
Date: Thu, 03 Apr 2025 17:23:10 +0000
Message-ID: <395801.patch.6afd8cd8f19c@nixpkgs.nixlore.dev>
In-Reply-To: <395801@nixpkgs.nixlore.dev>
References: <395801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395801/commits/6afd8cd8f19c307bf133bfdafbbd68dc8fc7a5a4
X-GitHub-Login: etehtsea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:

  ocserv[225874]: unknown option 'otp'
---
 pkgs/by-name/oc/ocserv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/ocserv/package.nix b/pkgs/by-name/oc/ocserv/package.nix
index 60ce8def4355..c8b6935b8629 100644
--- a/pkgs/by-name/oc/ocserv/package.nix
+++ b/pkgs/by-name/oc/ocserv/package.nix
@@ -18,6 +18,7 @@
   ronn,
   pam,
   libxcrypt,
+  oath-toolkit,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     pam
     libxcrypt
+    oath-toolkit
   ];
 
   meta = {
