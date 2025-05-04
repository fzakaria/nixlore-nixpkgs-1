From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openrct2: add kylerisse as maintainer
Date: Sun, 04 May 2025 20:08:04 +0000
Message-ID: <404200.patch.9cb28b66677e@nixpkgs.nixlore.dev>
In-Reply-To: <404200@nixpkgs.nixlore.dev>
References: <404200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404200/commits/9cb28b66677e32025cea4ff6e17dfefa225dd083
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index fb23e8333ab1..a7bb79b2a209 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -147,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       oxzi
       keenanweaver
+      kylerisse
     ];
   };
 })
