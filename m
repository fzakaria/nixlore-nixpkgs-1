From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nix-update: nativeBuildInputs -> build-system
Date: Mon, 16 Sep 2024 21:03:51 +0000
Message-ID: <342397.patch.d5137d4d2e65@nixpkgs.nixlore.dev>
In-Reply-To: <342397@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397/commits/d5137d4d2e6553360dd0efa9152a8be1bff7c434
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 884862c4f3aa..08f8fe9bcf1e 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -21,7 +21,7 @@ let
       hash = "sha256-JXls4EgMDAWtd736nXS2lYTUv9QIjRpkCTimxNtMN7Q=";
     };
 
-    nativeBuildInputs = [ python3Packages.setuptools ];
+    build-system = [ python3Packages.setuptools ];
 
     makeWrapperArgs = [
       "--prefix"
