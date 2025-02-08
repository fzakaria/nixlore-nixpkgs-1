From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.easy-format: 1.3.3 -> 1.3.4 Changelog: https://github.com/ocaml-community/easy-format/releases/tag/1.3.4 Diff: https://github.com/ocaml-community/easy-format/compare/1.3.3...1.3.4
Date: Sat, 08 Feb 2025 09:50:12 +0000
Message-ID: <380305.patch.3daaa5479e91@nixpkgs.nixlore.dev>
In-Reply-To: <380305@nixpkgs.nixlore.dev>
References: <380305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380305/commits/3daaa5479e91ea8c55f4720fc465e1cb932049b3
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/easy-format/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/easy-format/default.nix b/pkgs/development/ocaml-modules/easy-format/default.nix
index df1b30dd647a..d65b5863e86e 100644
--- a/pkgs/development/ocaml-modules/easy-format/default.nix
+++ b/pkgs/development/ocaml-modules/easy-format/default.nix
@@ -9,8 +9,8 @@ let
   params =
     if lib.versionAtLeast ocaml.version "4.08" then
       {
-        version = "1.3.3";
-        sha256 = "sha256:05n4mm1yz33h9gw811ivjw7x4m26lpmf7kns9lza4v6227lwmz7a";
+        version = "1.3.4";
+        sha256 = "sha256-Hb8FHp9oV03ebi4lSma5xSTKQl6As26Zr5btlkq2EMM=";
       }
     else
       {
