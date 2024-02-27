From: "Sanskarzz" <sanskar.gur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] added some changes
Date: Tue, 27 Feb 2024 17:36:19 +0000
Message-ID: <291892.patch.303015c2f807@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892/commits/303015c2f8070c1e4f581264f03bbfa1dee81dc0
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kyverno-chainsaw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
index e0283faaf6bb..d66aebf91975 100644
--- a/pkgs/by-name/ky/kyverno-chainsaw/package.nix
+++ b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
@@ -16,14 +16,14 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s" "-w"
-    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
-    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
+    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${finalAttrs.version}"
+    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${finalAttrs.version}"
     "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
   ];
 
   meta = with lib; {
-    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
-    homepage = "https://github.com/kyverno/chainsaw";
+    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";
+    homepage = "https://kyverno.github.io/chainsaw/";
     changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     mainProgram = "chainsaw";
