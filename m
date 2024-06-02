From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update doc/interoperability/cyclonedx.md
Date: Sun, 02 Jun 2024 08:46:12 +0000
Message-ID: <316626.patch.d8ffc2d91b97@nixpkgs.nixlore.dev>
In-Reply-To: <316626@nixpkgs.nixlore.dev>
References: <316626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316626/commits/d8ffc2d91b97b091b04ced8d1ed1072cd72e755b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/interoperability/cyclonedx.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/interoperability/cyclonedx.md b/doc/interoperability/cyclonedx.md
index b8c1bb5a803b..8ae7a267da1f 100644
--- a/doc/interoperability/cyclonedx.md
+++ b/doc/interoperability/cyclonedx.md
@@ -60,7 +60,7 @@ For example, the `fetchFromGitHub` is commonly used within Nixpkgs but should be
 | `nix:fod:url`    | URL to fetch |
 
 
-`nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following:
+`nix:fod` properties may be extracted and evaluated to a derivation using code similar to the following, assuming a fictitious function `filterPropertiesToAttrs`:
 
 ```nix
 { pkgs, filterPropertiesToAttrs, properties }:
