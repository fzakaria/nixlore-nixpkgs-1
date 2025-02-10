From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap-cli: 0-unstable-2024-11-11 -> 0-unstable-2025-01-19
Date: Mon, 10 Feb 2025 17:29:57 +0000
Message-ID: <380951.patch.88ca6d283021@nixpkgs.nixlore.dev>
In-Reply-To: <380951@nixpkgs.nixlore.dev>
References: <380951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380951/commits/88ca6d28302146ab36cd0854c6e11176a0728265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
index 71872a916407..2679e08eb4bf 100644
--- a/pkgs/by-name/ll/lldap-cli/package.nix
+++ b/pkgs/by-name/ll/lldap-cli/package.nix
@@ -15,13 +15,13 @@
 }:
 stdenv.mkDerivation {
   pname = "lldap-cli";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2025-01-19";
 
   src = fetchFromGitHub {
     owner = "Zepmann";
     repo = "lldap-cli";
-    rev = "2a80dc47c334c88faf3000b45c631bc2cea09906";
-    hash = "sha256-uk7SOiQmUYtoJnihSnPsu/7Er4wXX4xvPboJaNSMjkM=";
+    rev = "e383494b4dd89ae4e028958b268e200fd85a7a64";
+    hash = "sha256-k6UDLOyP+EvKmC1TmbMObgAw2IIs7ekIZxJOWbwc+jg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
