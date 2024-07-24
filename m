From: "Aaron Honeycutt" <aaronhoneycutt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix commit date
Date: Wed, 24 Jul 2024 15:29:09 +0000
Message-ID: <329685.patch.7f4f24ace23b@nixpkgs.nixlore.dev>
In-Reply-To: <329685@nixpkgs.nixlore.dev>
References: <329685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329685/commits/7f4f24ace23bf18056ab722beda287c55d4bceb8
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 849eb0ccbcf7..7d7dda916c16 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
 
   # COSMIC applications now uses vergen for the About page
   # Update the COMMIT_DATE to match when the commit was made
-  env.VERGEN_GIT_COMMIT_DATE = "2024-04-14";
+  env.VERGEN_GIT_COMMIT_DATE = "2024-07-24";
   env.VERGEN_GIT_SHA = src.rev;
 
   postPatch = ''
