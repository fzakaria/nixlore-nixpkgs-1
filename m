From: "Luka Klacar" <lukaklacar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: fix fetchurl hash
Date: Fri, 23 Aug 2024 12:20:03 +0000
Message-ID: <336762.patch.29c13e2d0c49@nixpkgs.nixlore.dev>
In-Reply-To: <336762@nixpkgs.nixlore.dev>
References: <336762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336762/commits/29c13e2d0c49541ed01d6c373bfbc6654a7ae57b
X-GitHub-Login: lklacar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/viber/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 65f16353014d..9459084a4873 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
   src = fetchurl {
     # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
     url = "https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
-    hash = "sha256-RrObmN21QOm5nk0R2avgCH0ulrfiUIo2PnyYWvQaGVw=";
+    hash = "sha256-9WHiI2WlsgEhCPkrQoAunmF6lSb2n5RgQJ2+sdnSShM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
