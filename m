From: "Mads Peter Rommedahl" <StoppingBuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] FreeTubeApp 0.23.2 -> 0.23.3
Date: Sat, 29 Mar 2025 18:55:43 +0000
Message-ID: <394411.patch.166749c36a72@nixpkgs.nixlore.dev>
In-Reply-To: <394411@nixpkgs.nixlore.dev>
References: <394411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394411/commits/166749c36a724a10612671391ccaecf38bd05031
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps FreeTubeApp to new version, which fixes an important bug.
---
 pkgs/by-name/fr/freetube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index b4002ae64ce1..b2d89a8d5b08 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -20,7 +20,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.23.2";
+  version = "0.23.3";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
