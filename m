From: "Luchang Jin" <ljin.luchang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: Add alternative src url
Date: Sat, 05 Jul 2025 08:18:06 +0000
Message-ID: <422651.patch.0ab9c95377a4@nixpkgs.nixlore.dev>
In-Reply-To: <422651@nixpkgs.nixlore.dev>
References: <422651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422651/commits/0ab9c95377a478ced6443c9f9b5308156a08899f
X-GitHub-Login: jinluchang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index d7e4ba177195..fd8e2a6944dd 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -24,7 +24,10 @@ let
   pname = "typora";
   version = "1.10.8";
   src = fetchurl {
-    url = "https://download.typora.io/linux/typora_${version}_amd64.deb";
+    urls = [
+      "https://download.typora.io/linux/typora_${version}_amd64.deb"
+      "https://download2.typoraio.cn/linux/typora_${version}_amd64.deb"
+    ];
     hash = "sha256-7auxTtdVafvM2fIpQVvEey1Q6eLVG3mLdjdZXcqSE/Q=";
   };
 
