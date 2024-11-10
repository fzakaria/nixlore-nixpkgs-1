From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] awsume: add mainProgram
Date: Sun, 10 Nov 2024 14:02:03 +0000
Message-ID: <354996.patch.fc985363b3f0@nixpkgs.nixlore.dev>
In-Reply-To: <354996@nixpkgs.nixlore.dev>
References: <354996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354996/commits/fc985363b3f0ac5e1780e77122b5a38f17cbd4e8
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awsume/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
index a6ee9f326c1d..ff83b6b6cf28 100644
--- a/pkgs/tools/admin/awsume/default.nix
+++ b/pkgs/tools/admin/awsume/default.nix
@@ -54,6 +54,7 @@ buildPythonApplication rec {
     description = "Utility for easily assuming AWS IAM roles from the command line";
     homepage = "https://github.com/trek10inc/awsume";
     license = [ licenses.mit ];
+    mainProgram = "awsume";
     maintainers = [ maintainers.nilp0inter ];
   };
 }
