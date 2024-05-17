From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] blockattack: use ninja
Date: Fri, 17 May 2024 18:21:39 +0000
Message-ID: <312500.patch.8ec62b508f97@nixpkgs.nixlore.dev>
In-Reply-To: <312500@nixpkgs.nixlore.dev>
References: <312500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312500/commits/8ec62b508f9779654a7501435920de328c57f876
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is faster (your mileage can vary).
---
 pkgs/by-name/bl/blockattack/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blockattack/package.nix b/pkgs/by-name/bl/blockattack/package.nix
index c76d149eed18..ce94ef1d72ed 100644
--- a/pkgs/by-name/bl/blockattack/package.nix
+++ b/pkgs/by-name/bl/blockattack/package.nix
@@ -8,6 +8,7 @@
 , fetchFromGitHub
 , gettext
 , gitUpdater
+, ninja
 , physfs
 , pkg-config
 , stdenv
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     SDL2
     cmake
+    ninja
     pkg-config
     gettext
     zip
