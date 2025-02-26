From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-idle: 1.0.0-alpha.5.1 -> 1.0.0-alpha.6
Date: Wed, 26 Feb 2025 18:48:45 +0000
Message-ID: <385350.patch.161d14a15203@nixpkgs.nixlore.dev>
In-Reply-To: <385350@nixpkgs.nixlore.dev>
References: <385350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385350/commits/161d14a15203226293f1629d3d6b32d9808ba2c2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-idle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-idle/package.nix b/pkgs/by-name/co/cosmic-idle/package.nix
index ffbab9fb9921..ef647949aa8b 100644
--- a/pkgs/by-name/co/cosmic-idle/package.nix
+++ b/pkgs/by-name/co/cosmic-idle/package.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cosmic-idle";
-  version = "1.0.0-alpha.5.1";
+  version = "1.0.0-alpha.6";
 
   src = fetchFromGitHub {
     owner = "pop-os";
