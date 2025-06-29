From: "definfo" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autocorrect: add definfo as maintainer
Date: Sun, 29 Jun 2025 17:38:36 +0000
Message-ID: <421070.patch.6d5153e727b6@nixpkgs.nixlore.dev>
In-Reply-To: <421070@nixpkgs.nixlore.dev>
References: <421070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421070/commits/6d5153e727b6420f72b6fd2d6fa99fee4bf86bc2
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autocorrect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autocorrect/package.nix b/pkgs/by-name/au/autocorrect/package.nix
index 13c8c0c6c78a..5eaa1e8110ae 100644
--- a/pkgs/by-name/au/autocorrect/package.nix
+++ b/pkgs/by-name/au/autocorrect/package.nix
@@ -40,6 +40,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://huacnlee.github.io/autocorrect";
     changelog = "https://github.com/huacnlee/autocorrect/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ definfo ];
   };
 }
