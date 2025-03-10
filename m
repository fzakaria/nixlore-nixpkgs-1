From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvirt-glib: adjust description
Date: Mon, 10 Mar 2025 13:18:43 +0000
Message-ID: <388682.patch.97be541890d2@nixpkgs.nixlore.dev>
In-Reply-To: <388682@nixpkgs.nixlore.dev>
References: <388682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388682/commits/97be541890d2864d98216af804a4da1a7dbe8cd3
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure that this is a C-library for development and not the
libvirt management tooling.
---
 pkgs/by-name/li/libvirt-glib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvirt-glib/package.nix b/pkgs/by-name/li/libvirt-glib/package.nix
index 6d37c6df19c3..63d1534f8c8f 100644
--- a/pkgs/by-name/li/libvirt-glib/package.nix
+++ b/pkgs/by-name/li/libvirt-glib/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "Library for working with virtual machines";
+    description = "wrapper library of libvirt for glib-based applications";
     longDescription = ''
       libvirt-glib wraps libvirt to provide a high-level object-oriented API better
       suited for glib-based applications, via three libraries:
