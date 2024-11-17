From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lact: add atemu to maintainers
Date: Sun, 17 Nov 2024 03:07:54 +0000
Message-ID: <356625.patch.bc2ad7fd696c@nixpkgs.nixlore.dev>
In-Reply-To: <356625@nixpkgs.nixlore.dev>
References: <356625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356625/commits/bc2ad7fd696cd6876fea4642b237cda6d8c52770
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lact/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 0ead394440d4..9181dec17b73 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage rec {
     description = "Linux AMDGPU Controller";
     homepage = "https://github.com/ilya-zlobintsev/LACT";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ figsoda ];
+    maintainers = with lib.maintainers; [ figsoda atemu ];
     platforms = lib.platforms.linux;
     mainProgram = "lact";
   };
