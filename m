From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprun-cli: 0.3.2 -> 0.5.2
Date: Mon, 16 Jun 2025 08:30:12 +0000
Message-ID: <417170.patch.f03a2e4f339f@nixpkgs.nixlore.dev>
In-Reply-To: <417170@nixpkgs.nixlore.dev>
References: <417170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417170/commits/f03a2e4f339f4f618c20d7f7ba18cea475aa389d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apprun-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apprun-cli/package.nix b/pkgs/by-name/ap/apprun-cli/package.nix
index 1ae19d83a0c5..2b9e7f9a0ad5 100644
--- a/pkgs/by-name/ap/apprun-cli/package.nix
+++ b/pkgs/by-name/ap/apprun-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "apprun-cli";
-  version = "0.3.2";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "fujiwara";
     repo = "apprun-cli";
     tag = "v${version}";
-    hash = "sha256-k8ZFDWIuUjYqDIm7JdiqjeF2qaPX0SaOgqk4oud09Lc=";
+    hash = "sha256-tBQgBu/5GDphkpb/c+NoUCAvcrlbjR8nABp8a+3Lr1U=";
   };
 
-  vendorHash = "sha256-WQRDkxL52RQmZn2aeE13pU4YGk8UjuZtS1lTNb53/hQ=";
+  vendorHash = "sha256-V+yVp59fA3g4NRtsuUTAetmrO0bIyfFMAJRsD6G+QgE=";
 
   ldflags = [
     "-s"
