From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libsbuf: add meta.platforms
Date: Wed, 07 May 2025 21:36:25 +0000
Message-ID: <405069.patch.26c7e9911128@nixpkgs.nixlore.dev>
In-Reply-To: <405069@nixpkgs.nixlore.dev>
References: <405069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405069/commits/26c7e99111285f5eb8c05695e9cbc90c9569c8f5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/darwin/apple-source-releases/libsbuf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
index 57467f657755..121ef395aac2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
@@ -81,5 +81,6 @@ bootstrapStdenv.mkDerivation (finalAttrs: {
       lib.licenses.bsd2
       lib.licenses.bsd3
     ];
+    platforms = lib.platforms.darwin;
   };
 })
