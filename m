From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hyphen: remove trailing whitespace
Date: Sun, 07 Jul 2024 15:46:58 +0000
Message-ID: <325290.patch.4205c0642c88@nixpkgs.nixlore.dev>
In-Reply-To: <325290@nixpkgs.nixlore.dev>
References: <325290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325290/commits/4205c0642c8879bc6f21fd44c277e446c9e2c5fe
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hyphen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
index 23e31e41a8c1..85bee97a76d5 100644
--- a/pkgs/development/libraries/hyphen/default.nix
+++ b/pkgs/development/libraries/hyphen/default.nix
@@ -23,7 +23,7 @@ in stdenv.mkDerivation rec {
     make install-libLTLIBRARIES
     make install-binSCRIPTS
     make install-includeHEADERS
-    
+
     # license
     install -D -m644 COPYING "$out/share/licenses/${pname}/LICENSE"
     runHook postInstall
