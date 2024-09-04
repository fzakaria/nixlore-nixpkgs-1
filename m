From: "TBWanderer" <125365236+TBWanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/cw/cwe-client-cli/package.nix
Date: Wed, 04 Sep 2024 21:20:36 +0000
Message-ID: <339629.patch.9df6091b36d7@nixpkgs.nixlore.dev>
In-Reply-To: <339629@nixpkgs.nixlore.dev>
References: <339629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339629/commits/9df6091b36d78a2520fea753e993239f3c3972d4
X-GitHub-Login: TBWanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/cw/cwe-client-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
index a7b41b4e4ab4..2973e84f4424 100644
--- a/pkgs/by-name/cw/cwe-client-cli/package.nix
+++ b/pkgs/by-name/cw/cwe-client-cli/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     owner = "NotBalds";
     repo = "cwe-client-cli";
     rev = "v${version}";
-    hash = "sha256-pL0jPS+zNRI+ED08LBBKb1ql4fxEVrKAsC8Upy2i/2U=";
+    hash = "sha256-3ehzERWV0/hV0Suy9LtCcp+xmaD13Chgu4a0gPT7cHs=";
   };
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
