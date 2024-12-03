From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmitool: fix hash
Date: Tue, 03 Dec 2024 20:05:30 +0000
Message-ID: <361541.patch.de0d5b399bd5@nixpkgs.nixlore.dev>
In-Reply-To: <361541@nixpkgs.nixlore.dev>
References: <361541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361541/commits/de0d5b399bd52fbb784876595a5b9bb2dc7b0249
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmitool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 6a098d6ccc54..873764e3c531 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -4,7 +4,7 @@ let
 
   iana-enterprise-numbers = fetchurl {
     url = "https://web.archive.org/web/20230312103209id_/https://www.iana.org/assignments/enterprise-numbers.txt";
-    sha256 = "sha256-huFWygMEylBKBMLV16UE6xLWP6Aw1FGYk5h1q5CErUs=";
+    sha256 = "sha256-3Z5uoOYfbF1o6MSgvnr00w4Z5w4IHc56L1voKDzeH/w=";
   };
 
 in stdenv.mkDerivation rec {
