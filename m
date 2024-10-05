From: "naillizard" <1164234+naillizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] style: forgot to format with nix fmt
Date: Sat, 05 Oct 2024 04:34:25 +0000
Message-ID: <346590.patch.87965a11ddc7@nixpkgs.nixlore.dev>
In-Reply-To: <346590@nixpkgs.nixlore.dev>
References: <346590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346590/commits/87965a11ddc7ac1b372b0bac3f30d0089934b365
X-GitHub-Login: naillizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/aws-nuke/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/aws-nuke/default.nix b/pkgs/tools/admin/aws-nuke/default.nix
index dcd5ecfa939c..0c55f7da980d 100644
--- a/pkgs/tools/admin/aws-nuke/default.nix
+++ b/pkgs/tools/admin/aws-nuke/default.nix
@@ -29,7 +29,11 @@ buildGoModule rec {
 
   subPackages = ["."];
 
-  ldflags = ["-s" "-w" "-extldflags=\"-static\""];
+  ldflags = [
+    "-s"
+    "-w"
+    "-extldflags=\"-static\""
+  ];
 
   postInstall = ''
     installShellCompletion --cmd aws-nuke \
