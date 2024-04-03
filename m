From: "Ben Lorenz" <bnlrnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wlr-layout-ui: fix license statement
Date: Wed, 03 Apr 2024 17:39:37 +0000
Message-ID: <301305.patch.b24ccc64b333@nixpkgs.nixlore.dev>
In-Reply-To: <301305@nixpkgs.nixlore.dev>
References: <301305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301305/commits/b24ccc64b3335e34a048bf190982cb09233077b9
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-layout-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
index de5c99e10f1d..b8041ea00409 100644
--- a/pkgs/by-name/wl/wlr-layout-ui/package.nix
+++ b/pkgs/by-name/wl/wlr-layout-ui/package.nix
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/fdev31/wlr-layout-ui/";
     changelog = "https://github.com/fdev31/wlr-layout-ui/releases/tag/${src.rev}";
     maintainers = with maintainers; [ bnlrnz ];
-    license = lib.license.unfree;
+    license = licenses.unfree;
     mainProgram = "wlrlui";
   };
 }
