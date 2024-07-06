From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libical: fix strict deps
Date: Sat, 06 Jul 2024 03:46:04 +0000
Message-ID: <324951.patch.5ef0a3a0e5f0@nixpkgs.nixlore.dev>
In-Reply-To: <324951@nixpkgs.nixlore.dev>
References: <324951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324951/commits/5ef0a3a0e5f067fd2650cf30c2d239320fa714b5
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add icu to nativeBuildInputs
---
 pkgs/development/libraries/libical/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
index d3ee9581305c..9d5db75bb121 100644
--- a/pkgs/development/libraries/libical/default.nix
+++ b/pkgs/development/libraries/libical/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    icu
     ninja
     perl
     pkg-config
