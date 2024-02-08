From: "Kenny Strawn" <Kenny.Strawn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Ensure wrapGAppsHook is properly imported
Date: Thu, 08 Feb 2024 19:17:40 +0000
Message-ID: <287296.patch.e7afa3d8026b@nixpkgs.nixlore.dev>
In-Reply-To: <287296@nixpkgs.nixlore.dev>
References: <287296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287296/commits/e7afa3d8026bdc3bb6cc49fa897aa364eb941e2a
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nmap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
index 1d6af55f8cff..f3d15e9203d5 100644
--- a/pkgs/tools/security/nmap/default.nix
+++ b/pkgs/tools/security/nmap/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libpcap, pkg-config, openssl, lua5_4, gtk3, gobject-introspection, python3
+{ lib, stdenv, fetchurl, libpcap, pkg-config, openssl, lua5_4, gtk3, gobject-introspection, python3, wrapGAppsHook
 , pcre, libssh2
 , withLua ? true
 }:
