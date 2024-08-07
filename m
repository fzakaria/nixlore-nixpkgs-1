From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openmpi: remove pmix reference from comment string
Date: Wed, 07 Aug 2024 11:59:53 +0000
Message-ID: <332983.patch.c6fea6694bee@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983/commits/c6fea6694bee753c4b97a133883e037912ec6399
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openmpi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index c695571ff1f8..38080e151f58 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -221,7 +221,7 @@ stdenv.mkDerivation (finalAttrs: {
         ))
         (lib.concatStringsSep "\n")
       ]}
-      # A symlink to ${lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
+      # A symlink to ''${lib.getDev pmix}/bin/pmixcc upstream puts here as well
       # from some reason.
       moveToOutput "bin/pcc" "''${!outputDev}"
 
