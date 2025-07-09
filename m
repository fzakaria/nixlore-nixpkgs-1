From: "Louis Bailleau" <louis13.bailleau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge: 138.0.3351.65 -> 138.0.3351.77
Date: Wed, 09 Jul 2025 09:01:04 +0000
Message-ID: <423727.patch.6df8184d859e@nixpkgs.nixlore.dev>
In-Reply-To: <423727@nixpkgs.nixlore.dev>
References: <423727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423727/commits/6df8184d859ee8c714134174a04338bf2f570d80
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 81d6d647cd59..de3ebc0f46f5 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -179,11 +179,11 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "microsoft-edge";
-  version = "138.0.3351.65";
+  version = "138.0.3351.77";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-    hash = "sha256-+8bV3pwoYvp4e0eJHj5/NSu15QiFwVJuGxFJkS76gwI=";
+    hash = "sha256-8D0aYlzkp5ol7s6m1342BJONiiQgyZeClREFw0mZqHY=";
   };
 
   # With strictDeps on, some shebangs were not being patched correctly
