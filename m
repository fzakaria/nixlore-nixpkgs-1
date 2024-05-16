From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] pipewire: 1.0.5 -> 1.0.6
Date: Thu, 16 May 2024 05:43:40 +0000
Message-ID: <312133.patch.0a1e4ef42907@nixpkgs.nixlore.dev>
In-Reply-To: <312133@nixpkgs.nixlore.dev>
References: <312133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312133/commits/0a1e4ef429073cee7ef975258b7170910f817280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/pipewire/-/compare/1.0.5...1.0.6

Changelog: https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.0.6
---
 pkgs/development/libraries/pipewire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 48f2dec6b89b..d052898d0d82 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -76,7 +76,7 @@ assert ldacbtSupport -> bluezSupport;
 
 stdenv.mkDerivation(finalAttrs: {
   pname = "pipewire";
-  version = "1.0.5";
+  version = "1.0.6";
 
   outputs = [
     "out"
@@ -92,7 +92,7 @@ stdenv.mkDerivation(finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     rev = finalAttrs.version;
-    sha256 = "sha256-lgrwN83eywMKdsm0ig9QATDt3U5RboJ4kyILE+ts9Ts=";
+    sha256 = "sha256-JrKSsYCMNRHHh92Sn/03Bq2gPaXNYTqmwaLXkE0axdA=";
   };
 
   patches = [
