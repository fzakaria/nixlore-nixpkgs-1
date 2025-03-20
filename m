From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] firefox-bin: update.nix: also update linux-aarch64 now
Date: Thu, 20 Mar 2025 15:15:24 +0000
Message-ID: <391586.patch.026aadf3737c@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/026aadf3737c98ecab8f73a0e0c4de859785275d
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5aa62a44bbcdae925d75c9f60e724528aab3048)
---
 pkgs/applications/networking/browsers/firefox-bin/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
index c64a49f270e1..471719e98278 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/update.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/update.nix
@@ -67,7 +67,7 @@ writeScript "update-${pname}" ''
     version = "$version";
     sources = [
   EOF
-  for arch in linux-x86_64 linux-i686; do
+  for arch in linux-x86_64 linux-i686 linux-aarch64; do
     # retriving a list of all tarballs for each arch
     #  - only select tarballs for current arch
     #  - only select tarballs for current version
