From: "kidsan" <8798449+Kidsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transcribe: 9.41.0 -> 9.41.2
Date: Tue, 09 Jul 2024 11:43:04 +0000
Message-ID: <325817.patch.627e00a6279e@nixpkgs.nixlore.dev>
In-Reply-To: <325817@nixpkgs.nixlore.dev>
References: <325817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325817/commits/627e00a6279e71fceec4ce2375ed164da7f1a7ac
X-GitHub-Login: Kidsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/transcribe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
index b9b60fb97b0b..16f0082ec790 100644
--- a/pkgs/applications/audio/transcribe/default.nix
+++ b/pkgs/applications/audio/transcribe/default.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation rec {
   pname = "transcribe";
-  version = "9.41.0";
+  version = "9.41.2";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchzip
         {
           url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-${version}.tar.gz";
-          sha256 = "sha256-qf5zfnl1Dhof08vJ9FNFr6qAz5Tk6z7lO1PuVcmRua0=";
+          sha256 = "sha256-VWfjtNbwK9ZiWgs161ubRy+IjSXXk3FEfMkmA6Jhz8A=";
         }
     else throw "Platform not supported";
 
