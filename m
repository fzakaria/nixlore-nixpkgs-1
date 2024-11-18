From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] folly: add techknowlogick to maintainers
Date: Mon, 18 Nov 2024 08:24:49 +0000
Message-ID: <356895.patch.0cefd8eeba56@nixpkgs.nixlore.dev>
In-Reply-To: <356895@nixpkgs.nixlore.dev>
References: <356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356895/commits/0cefd8eeba56f2170c6160b85b2ba1f31afca778
X-GitHub-Login: vcunat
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
