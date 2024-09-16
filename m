From: "Daniel Ziltener" <dziltener@lyrion.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chickenPackages.chickenEggs: re-enable lsp-server, transducers eggs
Date: Mon, 16 Sep 2024 17:37:50 +0000
Message-ID: <342360.patch.6542b4514029@nixpkgs.nixlore.dev>
In-Reply-To: <342360@nixpkgs.nixlore.dev>
References: <342360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342360/commits/6542b45140296b595c3f63f4e59643ca36e0df7e
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 5748897e0c74..b132036bbae4 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -216,7 +216,6 @@ in
   iup = broken;
   kiwi = broken;
   lmdb-ht = broken;
-  lsp-server = broken;
   mpi = broken;
   pyffi = broken;
   qt-light = broken;
@@ -225,7 +224,6 @@ in
   svn-client = broken;
   system = broken;
   tokyocabinet = broken;
-  transducers = broken;
   webview = broken;
 
   # mark broken darwin
