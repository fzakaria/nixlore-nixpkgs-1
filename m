From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] easyeffects: reorganize arguments
Date: Wed, 26 Jun 2024 01:16:33 +0000
Message-ID: <322534.patch.bb22412297f3@nixpkgs.nixlore.dev>
In-Reply-To: <322534@nixpkgs.nixlore.dev>
References: <322534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322534/commits/bb22412297f35e5b19d8bbc70a0819f406fe8ca2
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 2fd73221b6bb..b8103a6ec45b 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   stdenv,
-  appstream-glib,
-  desktop-file-utils,
-  deepfilternet,
   fetchFromGitHub,
+  appstream-glib,
   calf,
+  deepfilternet,
+  desktop-file-utils,
   fftw,
   fftwFloat,
   fmt_9,
