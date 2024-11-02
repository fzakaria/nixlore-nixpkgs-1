From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berglas: fix version test
Date: Sat, 02 Nov 2024 19:40:38 +0000
Message-ID: <353206.patch.b47334c435f7@nixpkgs.nixlore.dev>
In-Reply-To: <353206@nixpkgs.nixlore.dev>
References: <353206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353206/commits/b47334c435f79b303e2f474c6de73da20b48bf9e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/berglas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
index 363663af4133..87c1d8f2cba0 100644
--- a/pkgs/tools/admin/berglas/default.nix
+++ b/pkgs/tools/admin/berglas/default.nix
@@ -41,7 +41,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/GoogleCloudPlatform/berglas/internal/version.Version=${version}"
+    "-X github.com/GoogleCloudPlatform/berglas/v2/internal/version.version=${version}"
   ];
 
   postPatch = skipTestsCommand;
