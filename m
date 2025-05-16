From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-changes: 0.0.76 -> 0.0.78
Date: Fri, 16 May 2025 14:07:05 +0000
Message-ID: <407637.patch.d8366ff72f6f@nixpkgs.nixlore.dev>
In-Reply-To: <407637@nixpkgs.nixlore.dev>
References: <407637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407637/commits/d8366ff72f6f05bb547dc2a85a3bcea9051df335
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-changes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openapi-changes/package.nix b/pkgs/by-name/op/openapi-changes/package.nix
index ad81688f85dd..4b2225416adb 100644
--- a/pkgs/by-name/op/openapi-changes/package.nix
+++ b/pkgs/by-name/op/openapi-changes/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "openapi-changes";
-  version = "0.0.76";
+  version = "0.0.78";
 
   src = fetchFromGitHub {
     owner = "pb33f";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Z+jFfsreJYLdvxfFjmTr8SKHOV22iNDFKYUdi9/8QRI=";
+    hash = "sha256-Ct4VyYFqdMmROg9SE/pFNOJozSkQtKpgktJVgvtW/HA=";
   };
 
   # this test requires the `.git` of the project to be present
