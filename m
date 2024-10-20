From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termbench-pro: unpin fmt
Date: Sun, 20 Oct 2024 16:59:53 +0000
Message-ID: <350056.patch.bbede0362b61@nixpkgs.nixlore.dev>
In-Reply-To: <350056@nixpkgs.nixlore.dev>
References: <350056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350056/commits/bbede0362b611eea1e267a05553cad853b1fc896
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab4e0b8b7236..49dce6c1a9d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23234,7 +23234,7 @@ with pkgs;
     harfbuzz = harfbuzzFull;
   };
 
-  termbench-pro = callPackage ../development/libraries/termbench-pro { fmt = fmt_8; };
+  termbench-pro = callPackage ../development/libraries/termbench-pro { };
 
   telepathy-glib = callPackage ../development/libraries/telepathy/glib { };
 
