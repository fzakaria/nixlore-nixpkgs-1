From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] keep maintainer
Date: Tue, 17 Jun 2025 08:31:30 +0000
Message-ID: <417475.patch.81c8ecd4a449@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/81c8ecd4a4495f9f8c7d7c72507e70cf72d4d3bf
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
index 37189e8866fa..4f81b7fc4d5a 100644
--- a/pkgs/by-name/aw/awf/package.nix
+++ b/pkgs/by-name/aw/awf/package.nix
@@ -81,6 +81,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/luigifab/awf-extended";
     license = licenses.gpl3Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ luigifab ];
+    maintainers = with maintainers; [ michalrus ];
   };
 }
