From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: drop colord
Date: Sat, 16 Dec 2023 02:57:43 +0000
Message-ID: <274594.patch.03368c8b0b9a@nixpkgs.nixlore.dev>
In-Reply-To: <274594@nixpkgs.nixlore.dev>
References: <274594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274594/commits/03368c8b0b9a75a17cdd7131f0d63c15a639d7b3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not used since https://github.com/fwupd/fwupd/commit/0b522aef961a6ea1c9c0f96e83b722a22d5b527b
---
 pkgs/os-specific/linux/firmware/fwupd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index e96902a13029..ccab9bda9aae 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -22,7 +22,6 @@
 , valgrind
 , meson
 , libuuid
-, colord
 , ninja
 , gnutls
 , protobufc
@@ -184,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     elfutils
     libgudev
-    colord
     libjcat
     libuuid
     json-glib
