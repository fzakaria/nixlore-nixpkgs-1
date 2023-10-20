From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.overrideDerivation: inter-link the documentation
Date: Fri, 20 Oct 2023 13:38:10 +0000
Message-ID: <262301.patch.0695d3e8fe08@nixpkgs.nixlore.dev>
In-Reply-To: <262301@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301/commits/0695d3e8fe08dac78fc59354ae2f926915b0d6b6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 lib/customisation.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ed76699a23ee..61bb531d2f62 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -59,8 +59,7 @@ rec {
      injects `override` attribute which can be used to override arguments of
      the function.
 
-     Please refer to "Nixpkgs Contributors Guide" section
-     "<pkg>.overrideDerivation" to learn about `overrideDerivation` and caveats
+     Please refer to  documentation on [`<pkg>.overrideDerivation`](#sec-pkg-overrideDerivation) to learn about `overrideDerivation` and caveats
      related to its use.
 
      Example:
