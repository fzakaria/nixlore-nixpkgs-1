From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] vrcadvert: refactor
Date: Mon, 23 Dec 2024 22:53:28 +0000
Message-ID: <367765.patch.3788aaf9e6a7@nixpkgs.nixlore.dev>
In-Reply-To: <367765@nixpkgs.nixlore.dev>
References: <367765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367765/commits/3788aaf9e6a7e03388ec6f4ac37a52ec9cef413c
X-GitHub-Login: Bakan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ff58f5e65c6a0eed2315d0b2bac3f85cec6de6d)
---
 pkgs/by-name/vr/vrcadvert/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 3870aad0d857..cac7a9d85fd3 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -7,13 +7,13 @@
 }:
 
 buildDotnetModule rec {
-  pname = "VrcAdvert";
+  pname = "vrcadvert";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "galister";
     repo = "VrcAdvert";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-noIu5LV0yva94Kmdr39zb0kKXDaIrQ8DIplCj3aTIbQ=";
   };
 
