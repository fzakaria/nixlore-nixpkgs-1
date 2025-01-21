From: "Even Brenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.unleash-client-haskell: Add comment
Date: Tue, 21 Jan 2025 15:18:23 +0000
Message-ID: <375559.patch.261bcce0018c@nixpkgs.nixlore.dev>
In-Reply-To: <375559@nixpkgs.nixlore.dev>
References: <375559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375559/commits/261bcce0018c6cf8462f2f4047993ee7810398da
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0c695f64d62b..8135970963d2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2915,7 +2915,8 @@ self: super: {
   # Too strict bounds on base
   kewar = doJailbreak super.kewar;
 
-  # Too strict bounds on mtl, servant and servant-client
+  # Too strict bounds on aeson and text
+  # https://github.com/finn-no/unleash-client-haskell/issues/14
   unleash-client-haskell = doJailbreak super.unleash-client-haskell;
 
   # Tests rely on (missing) submodule
