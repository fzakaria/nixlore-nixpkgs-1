From: "Tristan McLeay" <cassowary@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add -fpermissive flag to rox-filer, which is old code
Date: Sun, 09 Feb 2025 08:30:08 +0000
Message-ID: <380560.patch.5c70776062a5@nixpkgs.nixlore.dev>
In-Reply-To: <380560@nixpkgs.nixlore.dev>
References: <380560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380560/commits/5c70776062a5f56598657d1750622cf8b1730b38
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/rox/rox-filer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/rox/rox-filer/default.nix b/pkgs/desktops/rox/rox-filer/default.nix
index b8d0b1c5b3cc..cffa6eca1bf7 100644
--- a/pkgs/desktops/rox/rox-filer/default.nix
+++ b/pkgs/desktops/rox/rox-filer/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
     libSM
   ];
   NIX_LDFLAGS = "-lm";
+  NIX_CFLAGS_COMPILE = " -fpermissive";
 
   patches = [
     ./rox-filer-2.11-in-source-build.patch
