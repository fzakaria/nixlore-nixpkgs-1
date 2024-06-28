From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sops: update homepage
Date: Fri, 28 Jun 2024 15:14:24 +0000
Message-ID: <323177.patch.db1d3a8f2281@nixpkgs.nixlore.dev>
In-Reply-To: <323177@nixpkgs.nixlore.dev>
References: <323177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323177/commits/db1d3a8f22817d9c41ea55c3ecdbbef6bace9fe2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/security/sops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
index 85830357e5b0..3ca39e21c2bc 100644
--- a/pkgs/tools/security/sops/default.nix
+++ b/pkgs/tools/security/sops/default.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
-    homepage = "https://github.com/getsops/sops";
+    homepage = "https://getsops.io/";
     description = "Simple and flexible tool for managing secrets";
     changelog = "https://github.com/getsops/sops/blob/v${version}/CHANGELOG.rst";
     mainProgram = "sops";
