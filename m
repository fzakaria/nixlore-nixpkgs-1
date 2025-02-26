From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cosmic-design-demo: prefix `0-` in unstable version
Date: Wed, 26 Feb 2025 19:13:31 +0000
Message-ID: <385355.patch.47fcada1f381@nixpkgs.nixlore.dev>
In-Reply-To: <385355@nixpkgs.nixlore.dev>
References: <385355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385355/commits/47fcada1f3818011ebaa032590866a654c761834
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-design-demo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-design-demo/package.nix b/pkgs/by-name/co/cosmic-design-demo/package.nix
index 30dae73af357..0cd7c569b7f1 100644
--- a/pkgs/by-name/co/cosmic-design-demo/package.nix
+++ b/pkgs/by-name/co/cosmic-design-demo/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "cosmic-design-demo";
-  version = "unstable-2024-01-08";
+  version = "0-unstable-2024-01-08";
 
   src = fetchFromGitHub {
     owner = "pop-os";
