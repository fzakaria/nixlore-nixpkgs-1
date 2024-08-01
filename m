From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.homf: apply natsukium's suggestions
Date: Thu, 01 Aug 2024 16:12:26 +0000
Message-ID: <331550.patch.1e93b01c8e4f@nixpkgs.nixlore.dev>
In-Reply-To: <331550@nixpkgs.nixlore.dev>
References: <331550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331550/commits/1e93b01c8e4f63306e5b6ca7546e1722257414cc
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homf/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
index 2b3a3ee52942..3bf4e0e7d60a 100644
--- a/pkgs/development/python-modules/homf/default.nix
+++ b/pkgs/development/python-modules/homf/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "duckinator";
-    repo = pname;
+    repo = "homf";
     rev = "refs/tags/v${version}";
     hash = "sha256-PU5VjBIVSMupTBh/qvVuZSFWpBbJOylCR02lONn9/qw=";
   };
@@ -44,6 +44,5 @@ buildPythonPackage rec {
     mainProgram = "homf";
     homepage = "https://github.com/duckinator/homf";
     maintainers = with maintainers; [ nicoo ];
-    platforms = platforms.all;
   };
 }
