From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rpl: Set myself as maintainer
Date: Tue, 27 Feb 2024 08:07:41 +0000
Message-ID: <291754.patch.d202ea415b2e@nixpkgs.nixlore.dev>
In-Reply-To: <291754@nixpkgs.nixlore.dev>
References: <291754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291754/commits/d202ea415b2eb002f067f00a5437fa5ad9d50030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afc0e00116da5d0f9a65cc14f3fc9785cb6e0208)
---
 pkgs/tools/text/rpl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
index c35c9a8163e9..cc36f93baf0f 100644
--- a/pkgs/tools/text/rpl/default.nix
+++ b/pkgs/tools/text/rpl/default.nix
@@ -31,6 +31,6 @@ python3Packages.buildPythonApplication rec {
     description = "Replace strings in files";
     homepage = "https://github.com/rrthomas/rpl";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ teto ];
+    maintainers = with maintainers; [ cbley ];
   };
 }
