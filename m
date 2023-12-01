From: "NixOS" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tart: 2.4.0 -> 2.4.1
Date: Fri, 01 Dec 2023 11:22:02 +0000
Message-ID: <271425.patch.44457922aa31@nixpkgs.nixlore.dev>
In-Reply-To: <271425@nixpkgs.nixlore.dev>
References: <271425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271425/commits/44457922aa31516457289559a37204911345a4c5
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/tart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index 8d18a36bac21..6afe021c36c5 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchurl {
     url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart.tar.gz";
-    sha256 = "sha256-FJaJe7aQJl8ELp6ledqoFzRTYCh5Qj3DSdh7uQv7kzg=";
+    sha256 = "sha256-dCKUwDC7M3u8/8yJQp/v0zy7GuB7SvjnRmTLtodUz80=";
   };
   sourceRoot = ".";
 
