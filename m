From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] folly: add techknowlogick to maintainers
Date: Tue, 19 Nov 2024 15:13:36 +0000
Message-ID: <357299.patch.0cefd8eeba56@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/0cefd8eeba56f2170c6160b85b2ba1f31afca778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c71ed296d791941e67e108cc39eec4b13a32b705)
---
 pkgs/by-name/fo/folly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 589c65c6f551..3d84de4ea5c7 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -199,6 +199,7 @@ stdenv.mkDerivation (finalAttrs: {
       abbradar
       pierreis
       emily
+      techknowlogick
     ];
   };
 })
