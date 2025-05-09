From: "SumitKumar-17" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_dragonflydb:_0.1.0_=E2=86=92_1.30.0?=
Date: Fri, 09 May 2025 14:54:00 +0000
Message-ID: <405608.patch.7875abbe2043@nixpkgs.nixlore.dev>
In-Reply-To: <405608@nixpkgs.nixlore.dev>
References: <405608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405608/commits/7875abbe2043f61201b5011d60d23c1820cbe7cb
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #405217

.

.
---
 pkgs/by-name/dr/dragonflydb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
index 5a38c54c07e7..9589d79f7618 100644
--- a/pkgs/by-name/dr/dragonflydb/package.nix
+++ b/pkgs/by-name/dr/dragonflydb/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "dragonflydb";
-  version = "0.1.0";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = "dragonfly";
     rev = "v${version}";
-    hash = "sha256-P6WMW/n+VezWDXGagT4B+ZYyCp8oufDV6MTrpKpLZcs=";
+    hash = "sha256-3n6os0olip22JayJGQZLCKjBkIQA0pko6Ja2p8NpeY4=";
     fetchSubmodules = true;
   };
 
