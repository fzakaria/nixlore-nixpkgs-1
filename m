From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] schismtracker: add missing libX11
Date: Wed, 02 Apr 2025 14:20:08 +0000
Message-ID: <395499.patch.08dcf8008e0c@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/08dcf8008e0c14729ec60945db86eef4c0d3f1ce
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/schismtracker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
index 57848bcb2b69..5d10db730f4f 100644
--- a/pkgs/applications/audio/schismtracker/default.nix
+++ b/pkgs/applications/audio/schismtracker/default.nix
@@ -7,6 +7,7 @@
   perl,
   pkg-config,
   SDL2,
+  libX11,
   libXext,
   Cocoa,
   utf8proc,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       SDL2
+      libX11
       utf8proc
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
