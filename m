From: "rwxg" <xaver.goessinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iterm2: 3.5.4 -> 3.5.10
Date: Sat, 04 Jan 2025 11:55:57 +0000
Message-ID: <370837.patch.7c8f4f9ad25f@nixpkgs.nixlore.dev>
In-Reply-To: <370837@nixpkgs.nixlore.dev>
References: <370837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370837/commits/7c8f4f9ad25fd5e69d28ee35cdada840989c594e
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99d697b87b118231962a0da12754ffe36d5a8ead)
---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index dc9542be003d..5c90f55b4625 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.5.4";
+  version = "3.5.10";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${lib.replaceStrings ["."] ["_"] version}.zip";
-    hash = "sha256-Sxj8OnaXh+UdAAf2hoHBQ8TuczYykhV37XvalNpwq7U=";
+    hash = "sha256-tvHAuHitB5Du8hqaBXmWzplrmaLF6QxV8SNsRyfCUfM=";
   };
 
   dontFixup = true;
