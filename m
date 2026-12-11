From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parca-debuginfo: 0.13.0 -> 0.13.2
Date: Fri, 11 Dec 2026 14:00:02 +0000
Message-ID: <600825.patch.e2a5e33423b3@nixpkgs.nixlore.dev>
In-Reply-To: <600825@nixpkgs.nixlore.dev>
References: <600825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600825/commits/e2a5e33423b372c7446a6eb172673487abed8693
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca-debuginfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parca-debuginfo/package.nix b/pkgs/by-name/pa/parca-debuginfo/package.nix
index 4a53697a84a1..0e2be529cc95 100644
--- a/pkgs/by-name/pa/parca-debuginfo/package.nix
+++ b/pkgs/by-name/pa/parca-debuginfo/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "parca-debuginfo";
-  version = "0.13.0";
+  version = "0.13.2";
 
   src = fetchFromGitHub {
     owner = "parca-dev";
     repo = "parca-debuginfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aFG4lMwiVZuuNq1+Q4Jz1+OywSy0oIF+VO7ZjDGQvi4=";
+    hash = "sha256-E27AIGj8AB2Q7HFpESphnDRxnQ37emKJlEiRpkQOQqU=";
   };
 
-  vendorHash = "sha256-bH7Y1y9BDMQJGtYfEaSrq+sWVLnovvV/uGbutJUXV2w=";
+  vendorHash = "sha256-QLm88g9/TnU9gNVAacKkPDKgsVaZ4iwifLQmR6z5vtI=";
 
   ldflags = [
     "-X=main.version=${finalAttrs.version}"
