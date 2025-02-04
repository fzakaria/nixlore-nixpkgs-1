From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hcp: add getchoo to maintainers
Date: Tue, 04 Feb 2025 01:22:02 +0000
Message-ID: <379223.patch.2e8f99c87f2b@nixpkgs.nixlore.dev>
In-Reply-To: <379223@nixpkgs.nixlore.dev>
References: <379223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379223/commits/2e8f99c87f2b2a49a3d665b711ae2b133f2d4fc6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
index 0610f72d58ef..d5a5cad3628c 100644
--- a/pkgs/by-name/hc/hcp/package.nix
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -54,11 +54,12 @@ buildGoModule rec {
   meta = {
     description = "HashiCorp Cloud Platform CLI";
     homepage = "https://github.com/hashicorp/hcp";
-    changelog = "https://github.com/hashicorp/hcp/releases/tag/v${version}";
+    changelog = "https://github.com/hashicorp/hcp/releases/tag/${src.tag}";
     mainProgram = "hcp";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       dbreyfogle
+      getchoo
     ];
   };
 }
