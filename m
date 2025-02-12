From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: 1.6.8 -> 1.6.9
Date: Wed, 12 Feb 2025 12:12:21 +0000
Message-ID: <381438.patch.b1e4cebc4872@nixpkgs.nixlore.dev>
In-Reply-To: <381438@nixpkgs.nixlore.dev>
References: <381438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381438/commits/b1e4cebc4872c00aa1e95c39aec846fcc38e3631
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 7506d33e295f..9862fe04fde7 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "1.6.8";
+  version = "1.6.9";
 
   src = fetchFromGitHub {
     owner = "GopeedLab";
     repo = "gopeed";
     tag = "v${version}";
-    hash = "sha256-Z6t652m420FcCK4V9sG9I+Dzc2OTyXwWunBhVSreyac=";
+    hash = "sha256-9I5wUNnFq9D1+0fsNLH5iDgNfQDMKHmvwHIqsvfZviY=";
   };
 
   metaCommon = {
