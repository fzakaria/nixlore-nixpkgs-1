From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update pkgs/by-name/ai/airwin2rack/package.nix
Date: Tue, 07 Jan 2025 11:34:28 +0000
Message-ID: <371759.patch.05367e6f7b32@nixpkgs.nixlore.dev>
In-Reply-To: <371759@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759/commits/05367e6f7b326775f833421992588edad638b39e
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwin2rack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 192ed39ac8a6..b05786bef308 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "baconpaul";
     repo = "airwin2rack";
-    rev = "db56d13f853831ab94a5e1713282e4e518f50d5c";
+    tag = "DAWPlugin";
     hash = "sha256-utqDmQgnYUtUv0E0xhO5rGx+9RXTAn8kKhTzkyXjcbE=";
     fetchSubmodules = true;
   };
