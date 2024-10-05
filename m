From: "naillizard" <1164234+naillizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] aws-nuke: styling didn't apply correctly last time
Date: Sat, 05 Oct 2024 04:34:26 +0000
Message-ID: <346590.patch.4dee44eec98b@nixpkgs.nixlore.dev>
In-Reply-To: <346590@nixpkgs.nixlore.dev>
References: <346590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346590/commits/4dee44eec98b484bb7a967711da12bab6a561d64
X-GitHub-Login: naillizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/aws-nuke/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/aws-nuke/default.nix b/pkgs/tools/admin/aws-nuke/default.nix
index 0c55f7da980d..5d6392b4793e 100644
--- a/pkgs/tools/admin/aws-nuke/default.nix
+++ b/pkgs/tools/admin/aws-nuke/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-foBVhvNH5Wh07eF1w3/dWmzXg1Dpm9IDm5PfBl1BGWQ=";
 
-  nativeBuildInputs = [installShellFiles];
+  nativeBuildInputs = [ installShellFiles ];
 
   overrideModAttrs = _: {
     preBuild = ''
@@ -27,7 +27,7 @@ buildGoModule rec {
 
   doCheck = false;
 
-  subPackages = ["."];
+  subPackages = [ "." ];
 
   ldflags = [
     "-s"
@@ -47,7 +47,7 @@ buildGoModule rec {
     homepage = "https://github.com/ekristen/aws-nuke";
     changelog = "https://github.com/ekristen/aws-nuke/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [grahamc];
+    maintainers = with maintainers; [ grahamc ];
     mainProgram = "aws-nuke";
   };
 }
