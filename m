From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: fix hash
Date: Tue, 03 Dec 2024 12:17:20 +0000
Message-ID: <361435.patch.09f0e9226890@nixpkgs.nixlore.dev>
In-Reply-To: <361435@nixpkgs.nixlore.dev>
References: <361435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361435/commits/09f0e9226890fa0cb723a9de4112adc2dee86ae6
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnu-efi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
index 7eb508f27ae9..a675633b503d 100644
--- a/pkgs/development/libraries/gnu-efi/default.nix
+++ b/pkgs/development/libraries/gnu-efi/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     owner = "ncroxon";
     repo = "gnu-efi";
     rev = version;
-    hash = "sha256-xtiKglLXm9m4li/8tqbOsyM6ThwGhyu/g4kw5sC4URY=";
+    hash = "sha256-WTXUIBiyWEVCKfhUUWK5vrK6XmcvsAMl4CuhEw5oYWI=";
   };
 
   buildInputs = [ pciutils ];
