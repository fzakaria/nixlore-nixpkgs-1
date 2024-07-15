From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.platforms.aarch: init
Date: Mon, 15 Jul 2024 12:39:23 +0000
Message-ID: <327353.patch.60e4e5de12cb@nixpkgs.nixlore.dev>
In-Reply-To: <327353@nixpkgs.nixlore.dev>
References: <327353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327353/commits/60e4e5de12cb324919687bcbb297c7df5fbec0f2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index b4cd5acfcc5b..3761ff156c0a 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -69,6 +69,7 @@ in {
 
   arm           = filterDoubles predicates.isAarch32;
   armv7         = filterDoubles predicates.isArmv7;
+  aarch         = filterDoubles predicates.isAarch;
   aarch64       = filterDoubles predicates.isAarch64;
   x86           = filterDoubles predicates.isx86;
   i686          = filterDoubles predicates.isi686;
