From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mergiraf: add defelo as maintainer
Date: Sun, 08 Jun 2025 20:52:07 +0000
Message-ID: <415112.patch.7bc9567dd2e4@nixpkgs.nixlore.dev>
In-Reply-To: <415112@nixpkgs.nixlore.dev>
References: <415112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415112/commits/7bc9567dd2e4e3a66157fd76fccf3f6b33b2c328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 213d22801443c0529c184818332a73100fc97554)
---
 pkgs/by-name/me/mergiraf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index 9b6e1f3cabd4..005043b4e71a 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       zimbatm
       genga898
+      defelo
     ];
     mainProgram = "mergiraf";
   };
