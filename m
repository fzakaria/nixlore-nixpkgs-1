From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix typo
Date: Fri, 08 Mar 2024 02:45:46 +0000
Message-ID: <294194.patch.652543f6f238@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194/commits/652543f6f23884ff4874400bf53d931bf15af9b3
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 33b817fe22ed..fa7c1d331b62 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -342,7 +342,7 @@ rec {
 
     1. `newScope` (`AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a`)
 
-       A function that Takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
+       A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
 
        Typical values are `callPackageWith` or `(makeScope callPackageWith f).newScope`.
 
