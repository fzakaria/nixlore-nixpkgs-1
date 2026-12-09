From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] cosmic-wallpapers: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:52 +0000
Message-ID: <599787.patch.2f34cf1b6447@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/2f34cf1b64476f45cfd6cb6bb4864d1fa1b1a7e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112052.0VJnUPbvlYCmPxEmGF2-I1hUTU6Trp7WeW8RYQbNbq8@z>

Diff: https://github.com/pop-os/cosmic-wallpapers/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit b4d46b934f8b84c7ae72ef9613e0df61ee2e6a0f)
---
 pkgs/by-name/co/cosmic-wallpapers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix
index 0c1a6bcfa41c..05b7d248081c 100644
--- a/pkgs/by-name/co/cosmic-wallpapers/package.nix
+++ b/pkgs/by-name/co/cosmic-wallpapers/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmic-wallpapers";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
