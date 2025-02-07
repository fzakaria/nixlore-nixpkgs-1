From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.io: 0-unstable-2025-01-23 -> 0-unstable-2025-02-06
Date: Fri, 07 Feb 2025 18:12:28 +0000
Message-ID: <380158.patch.79197604fec8@nixpkgs.nixlore.dev>
In-Reply-To: <380158@nixpkgs.nixlore.dev>
References: <380158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380158/commits/79197604fec8ded346a9fd469dc514965508f981
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index b6d748b141eb..c6c86211d9a3 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -39,7 +39,7 @@ let
       cleanArgs args
       // {
         pname = "astal-${name}";
-        version = "0-unstable-2025-01-23";
+        version = "0-unstable-2025-02-06";
 
         __structuredAttrs = true;
         strictDeps = true;
@@ -47,8 +47,8 @@ let
         src = fetchFromGitHub {
           owner = "Aylur";
           repo = "astal";
-          rev = "127e9cdcbf173846a3c40ddc0abfbb038df48042";
-          hash = "sha256-ZCxxshGN7XooabArcoGkYSNx5yVunqjKJi2aTv6cznI=";
+          rev = "173e35fb3b4e2e219524e1232e93683283e8fe81";
+          hash = "sha256-lVxK8StUBzK7xx68/JoXBbzKrYvD/Yub4vvJ9COnbrs=";
         };
 
         sourceRoot = "${finalAttrs.src.name}/${sourceRoot}";
