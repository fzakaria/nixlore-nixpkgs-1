From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/github-runners: remove newam from maintainers
Date: Sat, 07 Dec 2024 17:03:41 +0000
Message-ID: <362875.patch.4e163b67e838@nixpkgs.nixlore.dev>
In-Reply-To: <362875@nixpkgs.nixlore.dev>
References: <362875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362875/commits/4e163b67e83889bd6eb95fd9625fd76e20a32cf7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69fd74d8fe990a6362da60b16fc6027eb3b08ba2)
---
 .../modules/services/continuous-integration/github-runners.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runners.nix b/nixos/modules/services/continuous-integration/github-runners.nix
index 4a4608c2e4f8..3a4a13d92b56 100644
--- a/nixos/modules/services/continuous-integration/github-runners.nix
+++ b/nixos/modules/services/continuous-integration/github-runners.nix
@@ -6,5 +6,5 @@
     ./github-runner/service.nix
   ];
 
-  meta.maintainers = with lib.maintainers; [ veehaitch newam ];
+  meta.maintainers = with lib.maintainers; [ veehaitch ];
 }
