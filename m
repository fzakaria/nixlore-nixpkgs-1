From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.6.31-a6da06ad -> 1.7.3-6c31e21a
Date: Wed, 09 Jul 2025 10:32:33 +0000
Message-ID: <423742.patch.fd81356c3c58@nixpkgs.nixlore.dev>
In-Reply-To: <423742@nixpkgs.nixlore.dev>
References: <423742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423742/commits/fd81356c3c58e1c1fe7c4131394764d823721757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index eb36c6820ce6..faa2527c7e1c 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -29,9 +29,9 @@
 }:
 
 let
-  url = "https://app.hubstaff.com/download/9353-standard-linux-1-6-31-release/sh";
-  version = "1.6.31-a6da06ad";
-  sha256 = "sha256:07x8di08ln15mv3x7vp01wgs8zcd1rrzvmzygrl9anhx9zhgsr3b";
+  url = "https://app.hubstaff.com/download/9979-standard-linux-1-7-3-release/sh";
+  version = "1.7.3-6c31e21a";
+  sha256 = "sha256:1gvdw4inz3vcbx5b0swi64b9i7sglvd6lx2jk40wf4r57rhsdkiw";
 
   rpath = lib.makeLibraryPath [
     libX11
