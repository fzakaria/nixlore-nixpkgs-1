From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] src-cli: 6.3.0 -> 6.4.0
Date: Wed, 18 Jun 2025 10:40:31 +0000
Message-ID: <417799.patch.20607c08a132@nixpkgs.nixlore.dev>
In-Reply-To: <417799@nixpkgs.nixlore.dev>
References: <417799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417799/commits/20607c08a132de3ef86c2a63ae42af3a2e8e59a7
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index 0f84a15a6ea3..2e0d217a2553 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule rec {
   pname = "src-cli";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
