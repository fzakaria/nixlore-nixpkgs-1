From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaylock-plugin: unstable-2025-01-28 -> 1.8.0
Date: Mon, 03 Mar 2025 02:25:08 +0000
Message-ID: <386562.patch.d65eafc3b132@nixpkgs.nixlore.dev>
In-Reply-To: <386562@nixpkgs.nixlore.dev>
References: <386562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386562/commits/d65eafc3b132e5753700264a00b0d5161e41390f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaylock-plugin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 4e4e7fa258e7..3b3bd70ea87a 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation {
   pname = "swaylock-plugin";
-  version = "unstable-2025-01-28";
+  version = "1.8.0";
   src = fetchFromGitHub {
     owner = "mstoeckl";
     repo = "swaylock-plugin";
