From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goawk: 1.28.0 -> 1.29.0
Date: Wed, 18 Sep 2024 21:08:06 +0000
Message-ID: <342882.patch.e5a231c3f123@nixpkgs.nixlore.dev>
In-Reply-To: <342882@nixpkgs.nixlore.dev>
References: <342882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342882/commits/e5a231c3f1236d7994a97763397faff238eca01b
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/benhoyt/goawk/releases/tag/v1.29.0
---
 pkgs/tools/text/goawk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/goawk/default.nix b/pkgs/tools/text/goawk/default.nix
index dcd541d0bb76..c091ffccb58f 100644
--- a/pkgs/tools/text/goawk/default.nix
+++ b/pkgs/tools/text/goawk/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "goawk";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "benhoyt";
     repo = "goawk";
     rev = "v${version}";
-    hash = "sha256-3i8czhGFk8XqYaenKTmsvXt2kRSss++rS6amLxfM2DE=";
+    hash = "sha256-9M3SAlT9XpnsJvGB1nlx8tRIF9yt/B1EegJQfj8fCoY=";
   };
 
   vendorHash = null;
