From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.05] libgadu: mark as broken
Date: Sat, 17 May 2025 13:35:33 +0000
Message-ID: <407960.patch.b020a8478b75@nixpkgs.nixlore.dev>
In-Reply-To: <407960@nixpkgs.nixlore.dev>
References: <407960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407960/commits/b020a8478b75a66957f48560563aad2725013632
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #407956
---
 pkgs/by-name/li/libgadu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libgadu/package.nix b/pkgs/by-name/li/libgadu/package.nix
index 32cb229b441b..768f0ac5779e 100644
--- a/pkgs/by-name/li/libgadu/package.nix
+++ b/pkgs/by-name/li/libgadu/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
 
   meta = {
+    broken = true; # Unmaintained, will be removed in 25.11
     description = "Library to deal with gadu-gadu protocol (most popular polish IM protocol)";
     homepage = "https://libgadu.net/index.en.html";
     platforms = lib.platforms.linux;
