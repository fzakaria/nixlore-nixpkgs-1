From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] astal.io: 0-unstable-2025-03-17 -> 0-unstable-2025-03-21
Date: Sat, 05 Apr 2025 08:29:42 +0000
Message-ID: <396255.patch.4643643b2d4e@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/4643643b2d4e089b0ac0db61856c0c6062edecb0
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index 4a3e148212d2..5ef28e83396b 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -39,7 +39,7 @@ let
       cleanArgs args
       // {
         pname = "astal-${name}";
-        version = "0-unstable-2025-03-17";
+        version = "0-unstable-2025-03-21";
 
         __structuredAttrs = true;
         strictDeps = true;
@@ -47,8 +47,8 @@ let
         src = fetchFromGitHub {
           owner = "Aylur";
           repo = "astal";
-          rev = "e5a8e3b60e41d06450284baf7008abe4ac27a53d";
-          hash = "sha256-8gWNDDVS7TqLiS+eR1XhfMHBeknmTzLQ3ItB40OK3p0=";
+          rev = "dc0e5d37abe9424c53dcbd2506a4886ffee6296e";
+          hash = "sha256-5WgfJAeBpxiKbTR/gJvxrGYfqQRge5aUDcGKmU1YZ1Q=";
         };
 
         sourceRoot = "${finalAttrs.src.name}/${sourceRoot}";
