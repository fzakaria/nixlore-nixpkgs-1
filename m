From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] HentaiAtHome: 1.6.2 -> 1.6.3
Date: Mon, 13 May 2024 01:20:28 +0000
Message-ID: <311216.patch.e75ff603a7cd@nixpkgs.nixlore.dev>
In-Reply-To: <311216@nixpkgs.nixlore.dev>
References: <311216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311216/commits/e75ff603a7cda099f57f060f95fd48f8bb647e33
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96b45ea2b6622260ce3b2e6f28fb1559be78ef08)
---
 pkgs/applications/misc/HentaiAtHome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/HentaiAtHome/default.nix b/pkgs/applications/misc/HentaiAtHome/default.nix
index d5023c64fd1b..7c1cba95f30d 100644
--- a/pkgs/applications/misc/HentaiAtHome/default.nix
+++ b/pkgs/applications/misc/HentaiAtHome/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "HentaiAtHome";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchzip {
     url = "https://repo.e-hentai.org/hath/HentaiAtHome_${version}_src.zip";
-    hash = "sha256-ioL/GcnbYjt1IETH8521d1TcLGtENdFzceJui1ywXTY=";
+    hash = "sha512-kBB5mn9MwpkZ0z+Fl5ABs4YWBkXkMRcADYSAPkeifyhbYQQPOnijXKYZCkzE4UB3uQ1j6Kj6WnpO/4jquYEiOQ==";
     stripRoot = false;
   };
 
