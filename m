From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] soundwireserver: remove unused unzip dependency
Date: Mon, 14 Oct 2024 07:03:13 +0000
Message-ID: <348465.patch.53843dda7f15@nixpkgs.nixlore.dev>
In-Reply-To: <348465@nixpkgs.nixlore.dev>
References: <348465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348465/commits/53843dda7f15a18d46ce28b3f0363166d7d73c58
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundwireserver/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/so/soundwireserver/package.nix b/pkgs/by-name/so/soundwireserver/package.nix
index 7a761fc5f1ad..1d04e48129d5 100644
--- a/pkgs/by-name/so/soundwireserver/package.nix
+++ b/pkgs/by-name/so/soundwireserver/package.nix
@@ -2,7 +2,6 @@
   lib,
   qt5,
   autoPatchelfHook,
-  unzip,
   fetchzip,
   portaudio,
 }:
@@ -17,7 +16,6 @@ qt5.mkDerivation {
   };
 
   nativeBuildInputs = [
-    unzip
     autoPatchelfHook
   ];
 
