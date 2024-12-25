From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pinact: 1.1.0 -> 1.1.1
Date: Wed, 25 Dec 2024 07:48:01 +0000
Message-ID: <368078.patch.2316da9798ef@nixpkgs.nixlore.dev>
In-Reply-To: <368078@nixpkgs.nixlore.dev>
References: <368078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368078/commits/2316da9798ef5eba2b2a494f95c507710489d661
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suzuki-shunsuke/pinact/compare/v1.1.0...v1.1.1
---
 pkgs/by-name/pi/pinact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 95718e5d4d25..b2a7bbde40b1 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -8,12 +8,12 @@
 
 let
   pname = "pinact";
-  version = "1.1.0";
+  version = "1.1.1";
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "pinact";
     tag = "v${version}";
-    hash = "sha256-FOWlCKhMZhxWRb6079aSbTO3RR1Da7ZfjHb5N/ULl8o=";
+    hash = "sha256-nreKo4tH5fidevuWH4LYg4c0uoeiEFPF0qSYouC5N5w=";
   };
   mainProgram = "pinact";
 in
