From: "Dave Aitken" <dave.aitken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: bash -> bashInteractive
Date: Thu, 05 Sep 2024 19:06:52 +0000
Message-ID: <339875.patch.0c1c93508815@nixpkgs.nixlore.dev>
In-Reply-To: <339875@nixpkgs.nixlore.dev>
References: <339875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339875/commits/0c1c935088158a71ad85a1acb702b3a7ad7702ff
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/service.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 4b1fc230c2d3..30500c07ad5e 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -50,7 +50,7 @@ with lib;
       } // cfg.extraEnvironment;
 
       path = (with pkgs; [
-        bash
+        bashInteractive
         coreutils
         git
         gnutar
