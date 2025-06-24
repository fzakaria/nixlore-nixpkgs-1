From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] changes as reviewed
Date: Tue, 24 Jun 2025 08:38:26 +0000
Message-ID: <419494.patch.cac72d4feb39@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/cac72d4feb398665d08db30f7d6e1799db331ee1
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsym/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/dsym/package.nix b/pkgs/by-name/ds/dsym/package.nix
index 776889f05a96..c28073ea7d69 100644
--- a/pkgs/by-name/ds/dsym/package.nix
+++ b/pkgs/by-name/ds/dsym/package.nix
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "nerdbude";
     repo = "dsym";
-    rev = version;
+    tag = version;
     hash = "sha256-rJHW0/odcav/3H7REBhMqKlORpsFdWJdO5pzowFhbDY=";
   };
 
