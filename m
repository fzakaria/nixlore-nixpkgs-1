From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-actions-runner: 3.0.1 -> 3.1.0
Date: Thu, 09 Nov 2023 16:51:10 +0000
Message-ID: <266500.patch.80189d9062c0@nixpkgs.nixlore.dev>
In-Reply-To: <266500@nixpkgs.nixlore.dev>
References: <266500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266500/commits/80189d9062c0a4befc6c41b1d84b2149de36fef3
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://code.forgejo.org/forgejo/runner/src/tag/v3.1.0/RELEASE-NOTES.md
---
 .../forgejo-actions-runner/default.nix                      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
index f32c5b138aba..103b596f9944 100644
--- a/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "forgejo-actions-runner";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "forgejo";
     repo = "runner";
     rev = "v${version}";
-    hash = "sha256-idA74R6kbI7Bk0XvT7BOyctT0IKymsJoFCWgYrtZstU=";
+    hash = "sha256-qzDzbPtWmGY8Tj2JBcZ+Bn5+bsXmR/TA9F8LNWveJeQ=";
   };
 
-  vendorHash = "sha256-HE//SD/doMf42y2KF10JAuUe86hpFhCUM61da2NC5CE=";
+  vendorHash = "sha256-F8OErVb/8GsamdLzccWuYJ1zzI9NKBv3dSyNfxqSP3E=";
 
   ldflags = [
     "-s"
