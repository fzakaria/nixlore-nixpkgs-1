From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] module.nix aktualisieren
Date: Fri, 13 Sep 2024 11:24:02 +0000
Message-ID: <341561.patch.9a6d7cc9f787@nixpkgs.nixlore.dev>
In-Reply-To: <341561@nixpkgs.nixlore.dev>
References: <341561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341561/commits/9a6d7cc9f7870f37929e8baf8bd7cc3f42c834e8
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index f34390883a4e..63299df4c3a8 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -15,7 +15,7 @@
 , modRoot ? "./"
 
   # The SRI hash of the vendored dependencies.
-  # If `vendorHash` is `nulL`, no dependencies are fetched and
+  # If `vendorHash` is `null`, no dependencies are fetched and
   # the build relies on the vendor folder within the source.
 , vendorHash ? throw (
     if args'?vendorSha256 then
