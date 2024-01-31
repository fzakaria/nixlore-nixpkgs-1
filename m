From: "Sebastian" <sebastian.ertel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update pkgs/development/coq-modules/mathcomp-analysis/default.nix
Date: Wed, 31 Jan 2024 13:38:01 +0000
Message-ID: <285276.patch.bf5c3eccc489@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276/commits/bf5c3eccc4899f6d52874a58bdd668e7fa70a5e0
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pierre Roux <pierre.roux@onera.fr>
---
 pkgs/development/coq-modules/mathcomp-analysis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 50fd94fb49c2..665320523421 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -29,7 +29,7 @@ let
   release."0.2.3".sha256 = "0p9mr8g1qma6h10qf7014dv98ln90dfkwn76ynagpww7qap8s966";
 
   defaultVersion = with versions; lib.switch [ coq.version mathcomp.version ]  [
-      { cases = [ (range "8.15" "8.19") (range "2.0.0" "2.2.0")   ]; out = "1.0.0" ; }
+      { cases = [ (range "8.16" "8.19") (range "2.0.0" "2.2.0")   ]; out = "1.0.0" ; }
       { cases = [ (range "8.15" "8.19") (range "1.17.0" "1.19.0") ]; out = "0.7.0" ; }
       { cases = [ (range "8.14" "8.18") (range "1.13.0" "1.18.0") ]; out = "0.6.7" ; }
       { cases = [ (isGe "8.17")         (range "1.15.0" "1.18.0") ]; out = "0.6.6" ; }
