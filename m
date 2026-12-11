From: "p3nguinmeme" <67761419+p3nguinmeme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 14.0.0 -> 15.1.1
Date: Fri, 11 Dec 2026 22:55:55 +0000
Message-ID: <601072.patch.965f538e76a3@nixpkgs.nixlore.dev>
In-Reply-To: <601072@nixpkgs.nixlore.dev>
References: <601072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601072/commits/965f538e76a379ac5b9d6786210362ca154855ac
X-GitHub-Login: p3nguinmeme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index c21f238c3416..c0cfe6e218c8 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -33,12 +33,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "14.0.0";
+  version = "15.1.1";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
+    hash = "sha256-zBysTeFC/6m0PYu58P1OPt3cQkaLr+0BaWdUjqSUTKo=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -135,6 +135,7 @@ python3Packages.buildPythonApplication {
       setproctitle
       tidalapi
       unidecode
+      watchdog
       zeroconf
     ]
     ++ lib.optional withDiscordRPC pypresence
