From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] SDL2_sound: add a comment about possible dropping
Date: Thu, 26 Jun 2025 14:17:38 +0000
Message-ID: <420257.patch.d226b8e98f88@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257/commits/d226b8e98f88f9ae5bd9b4867ef26223ce15c70b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/SDL2_sound/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
index 39ff8c640e2a..90737834d386 100644
--- a/pkgs/by-name/sd/SDL2_sound/package.nix
+++ b/pkgs/by-name/sd/SDL2_sound/package.nix
@@ -7,6 +7,8 @@
   nix-update-script,
 }:
 
+# As of 2025-06-27 this library has no dependents in nixpkgs (https://github.com/NixOS/nixpkgs/pull/420339) and is
+# considered for deletion.
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2_sound";
   version = "2.0.4";
