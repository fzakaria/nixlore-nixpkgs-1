From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] fizz: add techknowlogick to maintainers
Date: Fri, 15 Nov 2024 16:38:17 +0000
Message-ID: <356219.patch.4871d4041422@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/4871d40414226e48c89c411b56fc668dea1cb23a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 3a4bc2daaae9..4c5c1efe08c6 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
       pierreis
       kylesferrazza
       emily
+      techknowlogick
     ];
   };
 })
