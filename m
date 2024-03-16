From: "Chloe Arciniega" <solely@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chore: change `src` hash
Date: Sat, 16 Mar 2024 01:28:11 +0000
Message-ID: <296306.patch.e41a2ebf2e3d@nixpkgs.nixlore.dev>
In-Reply-To: <296306@nixpkgs.nixlore.dev>
References: <296306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296306/commits/e41a2ebf2e3deaac5121f257d129ad1841fc01dd
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 4484b7adf982..3476112a569c 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-27998q9wbaNP1xYY+KHTBeJRfR6Q/K0LNdbRb3YHC6c=";
+    hash = "sha256-OyAGzlwwdEKBbJJ7h3glwx/THy2VvUn/kA/Df3arWQU=";
   };
 
   # NOTE: This requires pnpm 8.10.0 or newer
