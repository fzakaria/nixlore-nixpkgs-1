From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] kakoune-cr: fix version
Date: Wed, 12 Feb 2025 23:23:21 +0000
Message-ID: <381592.patch.13f5dc64ba27@nixpkgs.nixlore.dev>
In-Reply-To: <381592@nixpkgs.nixlore.dev>
References: <381592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381592/commits/13f5dc64ba271c14ab682295c7bf0f434a9e6fbe
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kakoune-cr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
index 4d97fc89794c..8a59b6757c6e 100644
--- a/pkgs/tools/misc/kakoune-cr/default.nix
+++ b/pkgs/tools/misc/kakoune-cr/default.nix
@@ -14,7 +14,7 @@ let
 in
 crystal.buildCrystalPackage rec {
   pname = "kakoune.cr";
-  version = "unstable-2021-11-12";
+  version = "0-unstable-2021-11-12";
 
   src = fetchFromGitHub {
     owner = "alexherbo2";
