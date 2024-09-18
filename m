From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/networking/ppp/default.nix
Date: Wed, 18 Sep 2024 14:36:14 +0000
Message-ID: <342814.patch.90f0857fdb0d@nixpkgs.nixlore.dev>
In-Reply-To: <342814@nixpkgs.nixlore.dev>
References: <342814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342814/commits/90f0857fdb0ddc6750a1bfec8fae8bd051edb45f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ppp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
index 66bf0322c78d..0ac39c7cec80 100644
--- a/pkgs/tools/networking/ppp/default.nix
+++ b/pkgs/tools/networking/ppp/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "ppp-project";
     repo = pname;
     rev = "ppp-${version}";
-    sha256 = "sha256-sjaBFP/A63+ycuZm3bxOxAAxMrVHZZFED2Uq8rBapdo=";
+    hash = "sha256-sjaBFP/A63+ycuZm3bxOxAAxMrVHZZFED2Uq8rBapdo=";
   };
 
   configureFlags = [
