From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blastem 0.6.2-unstable-2024-03-31 -> 0.6.2-unstable-2024-08-14
Date: Tue, 20 Aug 2024 08:11:01 +0000
Message-ID: <336019.patch.e85f5305f058@nixpkgs.nixlore.dev>
In-Reply-To: <336019@nixpkgs.nixlore.dev>
References: <336019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336019/commits/e85f5305f058ba73e3eb614fd668679104086be5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blastem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blastem/package.nix b/pkgs/by-name/bl/blastem/package.nix
index 6cc7e97c7c8b..d1ba8d3cb826 100644
--- a/pkgs/by-name/bl/blastem/package.nix
+++ b/pkgs/by-name/bl/blastem/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blastem";
-  version = "0.6.2-unstable-2024-03-31";
+  version = "0.6.2-unstable-2024-08-14";
 
   src = fetchhg {
     url = "https://www.retrodev.com/repos/blastem";
-    rev = "48ab1e3e5df5";
-    hash = "sha256-UZl5fIE7LJqxwS8kFJ3xr8BJyHF60dnRNeA5k7lAuxg=";
+    rev = "aa888682faa0";
+    hash = "sha256-0xw9O0o1pkJiXHyZer4nMJeLlRXS3Z4YYoLgfkrz3Yo=";
   };
 
   # will probably be fixed in https://github.com/NixOS/nixpkgs/pull/302481
