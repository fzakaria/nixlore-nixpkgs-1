From: =?utf-8?q?Marcel_M=C3=BCller?= <neikos@neikos.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bikeshed: Add hemera as maintainer
Date: Fri, 04 Jul 2025 11:52:25 +0000
Message-ID: <422394.patch.a1f7426e906d@nixpkgs.nixlore.dev>
In-Reply-To: <422394@nixpkgs.nixlore.dev>
References: <422394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422394/commits/a1f7426e906d6bf90b2bbf9256940fdef526eb5b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcel Müller <neikos@neikos.email>
(cherry picked from commit 72443cf91ad2fa4fc35cbe3cd798998b15f7003f)
---
 pkgs/applications/misc/bikeshed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
index 3d66432a50f7..f1fef08b3175 100644
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ b/pkgs/applications/misc/bikeshed/default.nix
@@ -102,6 +102,6 @@ buildPythonApplication rec {
     '';
     homepage = "https://tabatkins.github.io/bikeshed/";
     license = licenses.cc0;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hemera ];
   };
 }
