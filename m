From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: 05.01.01 -> 05.02.00-BETA-3
Date: Mon, 16 Dec 2024 01:11:35 +0000
Message-ID: <365476.patch.737778358800@nixpkgs.nixlore.dev>
In-Reply-To: <365476@nixpkgs.nixlore.dev>
References: <365476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365476/commits/737778358800899b175d912ecd840fefc4c15d35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index d0cd03d6329f..b0dc8bd391a6 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -16,14 +16,14 @@
 
 tcl.mkTclDerivation rec {
   pname = "remind";
-  version = "05.01.01";
+  version = "05.02.00-BETA-3";
 
   src = fetchFromGitea {
     domain = "git.skoll.ca";
     owner = "Skollsoft-Public";
     repo = "Remind";
     rev = version;
-    hash = "sha256-2qsJIdBsIttgofjB9Zd566I95mxkO7BTwUNPe50+bEY=";
+    hash = "sha256-VKRkR8RnnuHpBS+WolXZlmPzZlPCORbg+MBZ/76q5No=";
   };
 
   propagatedBuildInputs = lib.optionals withGui [
