From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] asleap: format
Date: Tue, 05 Nov 2024 18:11:48 +0000
Message-ID: <353881.patch.0f26ec60aabf@nixpkgs.nixlore.dev>
In-Reply-To: <353881@nixpkgs.nixlore.dev>
References: <353881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353881/commits/0f26ec60aabf53bcca95af7e1792c7daa7d8296f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e08f1da4a653b69b42e3dd80362a6748e1d1538c)
---
 pkgs/tools/networking/asleap/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
index 64494ede9c59..fc7dbb54ace5 100644
--- a/pkgs/tools/networking/asleap/default.nix
+++ b/pkgs/tools/networking/asleap/default.nix
@@ -1,4 +1,11 @@
-{lib, stdenv, fetchFromGitHub, openssl, libpcap, libxcrypt}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openssl,
+  libpcap,
+  libxcrypt,
+}:
 
 stdenv.mkDerivation rec {
   pname = "asleap";
@@ -11,7 +18,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
   };
 
-  buildInputs = [ openssl libpcap libxcrypt ];
+  buildInputs = [
+    openssl
+    libpcap
+    libxcrypt
+  ];
 
   installPhase = ''
     install -Dm755 asleap $out/bin/asleap
