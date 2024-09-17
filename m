From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: 1.1.0rc3 -> 1.1.0
Date: Tue, 17 Sep 2024 13:40:48 +0000
Message-ID: <342544.patch.a92693519fd4@nixpkgs.nixlore.dev>
In-Reply-To: <342544@nixpkgs.nixlore.dev>
References: <342544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342544/commits/a92693519fd4da631334ea7eb7029ac74f4c136d
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onedrivegui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 2277cb5248de..76dac0203c20 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "1.1.0rc3";
+  version = "1.1.0";
 
   setupPy = writeText "setup.py" ''
     from setuptools import setup
