From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opkssh: add sarcasticadmin as maintainer
Date: Thu, 27 Mar 2025 22:39:53 +0000
Message-ID: <393851.patch.19fee786992f@nixpkgs.nixlore.dev>
In-Reply-To: <393851@nixpkgs.nixlore.dev>
References: <393851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393851/commits/19fee786992fd77cdce19424fafde312e1e9af53
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opkssh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
index 5b675880a748..3e44836933b3 100644
--- a/pkgs/by-name/op/opkssh/package.nix
+++ b/pkgs/by-name/op/opkssh/package.nix
@@ -33,7 +33,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/openpubkey/opkssh";
     description = "Integrating SSO with SSH - short-lived SSH keys with an OpenID provider";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.johnrichardrinehart ];
+    maintainers = with lib.maintainers; [
+      johnrichardrinehart
+      sarcasticadmin
+    ];
     mainProgram = "opkssh";
   };
 })
