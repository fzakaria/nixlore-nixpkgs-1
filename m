From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] babeltrace2: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:11 +0000
Message-ID: <337609.patch.b05ec3caf748@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/b05ec3caf7489d899061e286e3bd8409f48cbb6b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babeltrace2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/babeltrace2/package.nix b/pkgs/by-name/ba/babeltrace2/package.nix
index ec9f15e679f8..778fb8c4bfd9 100644
--- a/pkgs/by-name/ba/babeltrace2/package.nix
+++ b/pkgs/by-name/ba/babeltrace2/package.nix
@@ -16,7 +16,7 @@
   enablePython ? false,
   python ? null,
   pythonPackages ? null,
-  swig,
+  swig4,
   ensureNewerSourcesForZipFilesHook,
 }:
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
       docbook_xsl
     ]
     ++ lib.optionals enablePython [
-      swig
+      swig4
       pythonPackages.setuptools
       ensureNewerSourcesForZipFilesHook
     ];
