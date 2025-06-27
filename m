From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] calligraphy: use tag instead of rev
Date: Fri, 27 Jun 2025 00:00:20 +0000
Message-ID: <420378.patch.bf9cef120b2c@nixpkgs.nixlore.dev>
In-Reply-To: <420378@nixpkgs.nixlore.dev>
References: <420378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420378/commits/bf9cef120b2cf3bc5730c85cb2dd3230d00fb064
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraphy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index 862f3427f5d3..c2068130393f 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
     domain = "gitlab.gnome.org";
     owner = "GeopJr";
     repo = "Calligraphy";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-KDml96oxnmTygTC+3rZ//wKv7xDSjw37+UHu3a3zuO4=";
   };
 
