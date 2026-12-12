From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opnborg: 0.1.240 -> 0.1.250
Date: Sat, 12 Dec 2026 01:29:21 +0000
Message-ID: <601120.patch.28dad88482e1@nixpkgs.nixlore.dev>
In-Reply-To: <601120@nixpkgs.nixlore.dev>
References: <601120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601120/commits/28dad88482e16dbe1cf5d284e1bd87e96ad67f27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opnborg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
index 59421dfd2dc6..7e25a4af5d13 100644
--- a/pkgs/by-name/op/opnborg/package.nix
+++ b/pkgs/by-name/op/opnborg/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "opnborg";
-  version = "0.1.240";
+  version = "0.1.250";
 
   src = fetchFromGitHub {
     owner = "paepckehh";
     repo = "opnborg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-39gK6nEzCs+yGiOi945htFscGi/NEekwHKpU11Uz41c=";
+    hash = "sha256-RGiB7TCyydR67OTBml1u9Zhji+Arfq6DyBKtkStXPpM=";
   };
 
-  vendorHash = "sha256-z0WPtp7yu3sJwA1ymb8HucKntP3yXGxFwESR4qiholE=";
+  vendorHash = "sha256-/L2gILqnf6U2Jnn9fq8fhmlvUCYj412zh8yIuADMB6I=";
 
   ldflags = [
     "-s"
