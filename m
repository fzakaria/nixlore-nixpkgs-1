From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/9]_kminion:_2.2.7_=E2=86=92_2.2.8?=
Date: Mon, 10 Jun 2024 13:15:43 +0000
Message-ID: <318792.patch.bbcccf995a82@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/bbcccf995a829486fc3f35a9f0cb701329600186
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kminion/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 2575ff228e1b..1f642cc5670d 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule {
   pname = "kafka-minion";
-  version = "2.2.7";
+  version = "2.2.8";
 
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "kminion";
-    rev = "0c90d4301ed4600d1aaf3345b6f16587d2f282fc";
-    hash = "sha256-CWjX46Sfc9Xj+R7+CZeMuTY0iUStzyZXI4FotwqR44M=";
+    rev = "v${version}";
+    hash = "sha256-y9FcvWJ9izS5vkgDsiHa8TKdS4jOYLMOHJUyCPsmTZ4=";
   };
 
-  vendorHash = "sha256-6yfQVoY/bHMA4s0IN5ltnQdHWnE3kIKza36uEcGa11U=";
+  vendorHash = "sha256-ekOS16B2AIB4LQXOLbiaOMUvtqy8f51UJfu0uhn4gzg=";
 
   doCheck = false;
 
