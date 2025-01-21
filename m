From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add bash to buildInputs
Date: Tue, 21 Jan 2025 22:31:23 +0000
Message-ID: <375656.patch.0048371cce36@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656/commits/0048371cce3694e7122050c4fb962126c3b5d39c
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softether/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
index b6b7312cc6fd..bf850b4a8afb 100644
--- a/pkgs/by-name/so/softether/package.nix
+++ b/pkgs/by-name/so/softether/package.nix
@@ -6,6 +6,7 @@
   readline,
   ncurses,
   zlib,
+  bash,
   dataDir ? "/var/lib/softether",
 }:
 
@@ -25,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     ncurses
     zlib
+    bash
   ];
 
   preConfigure = ''
