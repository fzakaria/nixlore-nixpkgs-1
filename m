From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scid: 5.0.2 -> 5.1.202601
Date: Sat, 21 Dec 2024 15:42:02 +0000
Message-ID: <367137.patch.e2f93be26816@nixpkgs.nixlore.dev>
In-Reply-To: <367137@nixpkgs.nixlore.dev>
References: <367137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367137/commits/e2f93be26816818f51b9ab7cbb24b4d48eb2aadc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scid/package.nix b/pkgs/by-name/sc/scid/package.nix
index ed1d0049b5d3..1542f0aaf91b 100644
--- a/pkgs/by-name/sc/scid/package.nix
+++ b/pkgs/by-name/sc/scid/package.nix
@@ -11,13 +11,13 @@
 
 tcl.mkTclDerivation rec {
   pname = "scid";
-  version = "5.0.2";
+  version = "5.1.202601";
 
   src = fetchFromGitHub {
     owner = "benini";
     repo = "scid";
     rev = "v${version}";
-    hash = "sha256-5WGZm7EwhZAMKJKxj/OOIFOJIgPBcc6/Bh4xVAlia4Y=";
+    hash = "sha256-S5G28RB0i97dT/hXWpsA6mp6AuiBylzoeXGIbQKZiNM=";
   };
 
   postPatch = ''
