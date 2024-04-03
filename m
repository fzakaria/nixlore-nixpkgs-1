From: "Ben Lorenz" <bnlrnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wlr-layout-ui: add license
Date: Wed, 03 Apr 2024 17:39:36 +0000
Message-ID: <301305.patch.2d11a3738e80@nixpkgs.nixlore.dev>
In-Reply-To: <301305@nixpkgs.nixlore.dev>
References: <301305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301305/commits/2d11a3738e8074ffcd225ded4cf70b524e2e12b3
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-layout-ui/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
index 4ede82840b36..de5c99e10f1d 100644
--- a/pkgs/by-name/wl/wlr-layout-ui/package.nix
+++ b/pkgs/by-name/wl/wlr-layout-ui/package.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/fdev31/wlr-layout-ui/";
     changelog = "https://github.com/fdev31/wlr-layout-ui/releases/tag/${src.rev}";
     maintainers = with maintainers; [ bnlrnz ];
-    mainProgram = "wlr-layout-ui";
+    license = lib.license.unfree;
+    mainProgram = "wlrlui";
   };
 }
