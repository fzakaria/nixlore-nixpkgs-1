From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] optinix: add myself to maintainers
Date: Wed, 19 Feb 2025 04:33:55 +0000
Message-ID: <383244.patch.4ba2c1d45a06@nixpkgs.nixlore.dev>
In-Reply-To: <383244@nixpkgs.nixlore.dev>
References: <383244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383244/commits/4ba2c1d45a06ad312fa39bbbd300adcd317ab9b9
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/op/optinix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
index 221b72130dae..044b190e4e20 100644
--- a/pkgs/by-name/op/optinix/package.nix
+++ b/pkgs/by-name/op/optinix/package.nix
@@ -38,7 +38,10 @@ buildGoModule rec {
     description = "Tool for searching options in Nix";
     homepage = "https://gitlab.com/hmajid2301/optinix";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hmajid2301 ];
+    maintainers = with lib.maintainers; [
+      hmajid2301
+      brianmcgillion
+    ];
     changelog = "https://gitlab.com/hmajid2301/optinix/-/releases/v${version}";
     mainProgram = "optinix";
   };
