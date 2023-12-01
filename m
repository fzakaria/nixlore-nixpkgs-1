From: "mr360" <qd0097@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] refactor: resolve editor config issues
Date: Fri, 01 Dec 2023 09:58:48 +0000
Message-ID: <271392.patch.3e1a2367715f@nixpkgs.nixlore.dev>
In-Reply-To: <271392@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392/commits/3e1a2367715f7b4a5686f88f76cf25a497b9dd08
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devcontainers-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
index 3942d3aee615..d3188e312099 100644
--- a/pkgs/development/tools/devcontainers-cli/default.nix
+++ b/pkgs/development/tools/devcontainers-cli/default.nix
@@ -45,4 +45,4 @@ stdenv.mkDerivation {
     platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
     maintainers = with maintainers; [ mr360 ];
   };
-}
\ No newline at end of file
+}
