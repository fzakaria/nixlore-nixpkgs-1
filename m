From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] activemq: use mirror url
Date: Wed, 07 May 2025 22:34:48 +0000
Message-ID: <405080.patch.cd7dd56527fc@nixpkgs.nixlore.dev>
In-Reply-To: <405080@nixpkgs.nixlore.dev>
References: <405080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405080/commits/cd7dd56527fc495a96830489ac06c5d7d30ac3d3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial backport of d124a64295c3b1fefcd292a30150b50b7861c673
---
 pkgs/by-name/ac/activemq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
index cbab20e336f7..9898b183c3cf 100644
--- a/pkgs/by-name/ac/activemq/package.nix
+++ b/pkgs/by-name/ac/activemq/package.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "https://archive.apache.org/dist/activemq/${version}/apache-activemq-${version}-bin.tar.gz";
+    url = "mirror://apache/activemq/${version}/apache-activemq-${version}-bin.tar.gz";
     hash = "sha256-JrLLSm6+Be1vSBTTryRcZfbiGK0PrmJ/pM2uYnGuN9E=";
   };
 
