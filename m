From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ct/tasks.nix: invoke lib/tests/release.nix from single CT entry point
Date: Sun, 03 Dec 2023 06:14:06 +0000
Message-ID: <271819.patch.55834bb8cab6@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/55834bb8cab6ae57c2ed05947ff9b457f5c605d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ct/tasks.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/ct/tasks.nix b/ct/tasks.nix
index f35a6b77d1bd..971d3df83af9 100644
--- a/ct/tasks.nix
+++ b/ct/tasks.nix
@@ -34,11 +34,9 @@ let
       ${pkgs.nix}/bin/nix-build ./pkgs/test/release
     '';
 
-    /*
     libtests = ''
       ${pkgs.nix}/bin/nix-build ./lib/tests/release.nix
     '';
-    */
   };
 
 in
