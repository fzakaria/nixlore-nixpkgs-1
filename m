From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] agorakit: 1.9.3 -> 1.11
Date: Fri, 04 Jul 2025 06:09:56 +0000
Message-ID: <422302.patch.11688b33b41a@nixpkgs.nixlore.dev>
In-Reply-To: <422302@nixpkgs.nixlore.dev>
References: <422302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422302/commits/11688b33b41addada7110c43385cf3ace8375c56
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index 97e9a395c98d..22d7e6274464 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -8,13 +8,13 @@
 
 php82.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
-  version = "1.9.3";
+  version = "1.11";
 
   src = fetchFromGitHub {
     owner = "agorakit";
     repo = "agorakit";
-    tag = finalAttrs.version;
-    sha256 = "sha256-mBBl/8nXG3FsMeecbERLyY2tGFhh+5nS8A4nd7HI+8c=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-YCHszRi+atEkaM9bHncpRtQsuiS6P22yKSqYzXq8flk=";
   };
 
   installPhase = ''
@@ -27,7 +27,7 @@ php82.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-PBymOrvorGfByTBVu/r+kBxQya5qIlu07mfu4ttT7xs=";
+  vendorHash = "sha256-tBB3Zl/N1XqPTD84at5WoGrD0G5rJbobk4E8BFOSm+M=";
   composerStrictValidation = false;
 
   passthru.updateScript = nix-update-script { };
