From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-cli-extensions.ssh: fix changelog
Date: Tue, 04 Feb 2025 11:12:31 +0000
Message-ID: <379323.patch.84038338bd40@nixpkgs.nixlore.dev>
In-Reply-To: <379323@nixpkgs.nixlore.dev>
References: <379323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379323/commits/84038338bd4016b49214047a3f54630a86407901
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 823ab0fb0989..579d1b97910d 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -121,7 +121,10 @@
       oras
       oschmod
     ];
-    meta.maintainers = with lib.maintainers; [ gordon-bp ];
+    meta = {
+      maintainers = with lib.maintainers; [ gordon-bp ];
+      changelog = "https://github.com/Azure/azure-cli-extensions/blob/ssh-${version}/src/ssh/HISTORY.md";
+    };
   };
 
   storage-preview = mkAzExtension rec {
