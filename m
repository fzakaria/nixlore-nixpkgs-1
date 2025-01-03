From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vfkit: remove code for macOS < 11
Date: Fri, 03 Jan 2025 18:20:18 +0000
Message-ID: <370693.patch.eb7ca3b17aeb@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693/commits/eb7ca3b17aeb95d57740fc426aba3772aeb33c41
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vf/vfkit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vf/vfkit/package.nix b/pkgs/by-name/vf/vfkit/package.nix
index eae906003eee..bba85ce7f198 100644
--- a/pkgs/by-name/vf/vfkit/package.nix
+++ b/pkgs/by-name/vf/vfkit/package.nix
@@ -3,7 +3,6 @@
   apple-sdk_14,
   buildGoModule,
   darwin,
-  darwinMinVersionHook,
   fetchFromGitHub,
   testers,
   vfkit,
@@ -36,7 +35,6 @@ buildGoModule rec {
 
   buildInputs = [
     apple-sdk_14
-    (darwinMinVersionHook "11")
   ];
 
   postFixup = ''
