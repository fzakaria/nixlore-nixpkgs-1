From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spade: 0.10.0 -> 0.10.0^{}
Date: Fri, 27 Sep 2024 08:09:57 +0000
Message-ID: <344831.patch.49ccd8bd245b@nixpkgs.nixlore.dev>
In-Reply-To: <344831@nixpkgs.nixlore.dev>
References: <344831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344831/commits/49ccd8bd245b3b886b2bc7b0d6079c5d5eb1fe6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spade/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 678bcfc7235d..1623e3a013e3 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "spade";
-  version = "0.10.0";
+  version = "0.10.0^{}";
 
   src = fetchFromGitLab {
     owner = "spade-lang";
