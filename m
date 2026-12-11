From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: remove invalid dontPatchElf attribute
Date: Fri, 11 Dec 2026 22:31:27 +0000
Message-ID: <601061.patch.15e66e86e7c5@nixpkgs.nixlore.dev>
In-Reply-To: <601061@nixpkgs.nixlore.dev>
References: <601061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601061/commits/15e66e86e7c513a3ccb5b988b274e3901efc69b6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 2d9d3561760b..094e621edf8e 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -28,8 +28,6 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-Df1EVzKYWo5o2cvP3kFGcNKEuDu3fZno4OTKBe37IK8=";
 
-  dontPatchElf = stdenv.hostPlatform.isDarwin;
-
   nativeBuildInputs = [
     jq
     pkg-config
