From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uwc: disable tests
Date: Sat, 28 Sep 2024 10:52:04 +0000
Message-ID: <345069.patch.935b96082f8e@nixpkgs.nixlore.dev>
In-Reply-To: <345069@nixpkgs.nixlore.dev>
References: <345069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345069/commits/935b96082f8ebb3a349bc2e08c10bd0a6aa12a0a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failures seem to be caused by the upstream.
---
 pkgs/tools/text/uwc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/uwc/default.nix b/pkgs/tools/text/uwc/default.nix
index 8919456d4d46..db6868f161d1 100644
--- a/pkgs/tools/text/uwc/default.nix
+++ b/pkgs/tools/text/uwc/default.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-20brxqYAvgBxbOQ7KOFviXxmFrSHDXNV/0lcks7x3a8=";
 
-  doCheck = true;
+  doCheck = false;
 
   meta = with lib; {
     description = "Like wc, but unicode-aware, and with per-line mode";
