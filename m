From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.gogol-core: base64_1_0 => base64
Date: Fri, 27 Dec 2024 16:27:13 +0000
Message-ID: <368578.patch.0cbd903dcc4b@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578/commits/0cbd903dcc4b89a1680373e824935b0c0888c949
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff84591a94ae..e18092bbd6ee 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3109,7 +3109,7 @@ in
     super.gogol-core
     [
       (setGogolSourceRoot "lib/gogol-core")
-      (addBuildDepend self.base64_1_0)
+      (addBuildDepend self.base64)
       (overrideCabal (drv: { editedCabalFile = null; revision = null; }))
     ];
   gogol = assert super.gogol.version == "0.5.0"; setGogolSourceRoot "lib/gogol" super.gogol;
