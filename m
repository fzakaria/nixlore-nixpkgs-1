From: "Dave Aitken" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bash -> bashInteractive in runner
Date: Fri, 17 Nov 2023 11:09:49 +0000
Message-ID: <268091.patch.4254aec53db7@nixpkgs.nixlore.dev>
In-Reply-To: <268091@nixpkgs.nixlore.dev>
References: <268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268091/commits/4254aec53db7bfcb538f42733b86e13cf5440bf9
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner/service.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index 4d8d4e7e3b09..91838e2db0ed 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -37,7 +37,7 @@ in
   } // cfg.extraEnvironment;
 
   path = (with pkgs; [
-    bash
+    bashInteractive
     coreutils
     git
     gnutar
