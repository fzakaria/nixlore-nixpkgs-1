From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opkssh: update description
Date: Thu, 27 Mar 2025 22:39:54 +0000
Message-ID: <393851.patch.4a26827d4085@nixpkgs.nixlore.dev>
In-Reply-To: <393851@nixpkgs.nixlore.dev>
References: <393851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393851/commits/4a26827d408578017c77cf24aba736449e7b6a5e
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opkssh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
index 3e44836933b3..88d348e32f1a 100644
--- a/pkgs/by-name/op/opkssh/package.nix
+++ b/pkgs/by-name/op/opkssh/package.nix
@@ -31,7 +31,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/openpubkey/opkssh";
-    description = "Integrating SSO with SSH - short-lived SSH keys with an OpenID provider";
+    description = "Enables SSH to be used with OpenID Connect";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       johnrichardrinehart
