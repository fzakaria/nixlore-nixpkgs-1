From: "Hugh Mandalidis" <hmandalidis@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslls: add support for all platforms
Date: Fri, 23 Feb 2024 04:32:29 +0000
Message-ID: <290760.patch.104ad1c1fa5f@nixpkgs.nixlore.dev>
In-Reply-To: <290760@nixpkgs.nixlore.dev>
References: <290760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290760/commits/104ad1c1fa5fc5a9bb9abca3ce13cba75f118ad5
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/glslls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/glslls/default.nix b/pkgs/development/tools/language-servers/glslls/default.nix
index 093f6c583b16..ce1f65be3754 100644
--- a/pkgs/development/tools/language-servers/glslls/default.nix
+++ b/pkgs/development/tools/language-servers/glslls/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/svenstaro/glsl-language-server";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ declan ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 })
