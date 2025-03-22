From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modsecurity_standalone: 2.9.7 -> 2.9.8
Date: Sat, 22 Mar 2025 18:37:10 +0000
Message-ID: <392172.patch.cfc8fc76c768@nixpkgs.nixlore.dev>
In-Reply-To: <392172@nixpkgs.nixlore.dev>
References: <392172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392172/commits/cfc8fc76c768f379af8f783b87e2ca54342f53fc
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index ffcefb8beb7b..e87cd1720579 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "owasp-modsecurity";
     repo = "modsecurity";
     rev = "v${version}";
-    sha256 = "sha256-hJ8wYeC83dl85bkUXGZKHpHzw9QRgtusj1/+Coxsx0k=";
+    hash = "sha256-fJ5XeO5m5LlImAuzIvXVVWkc9awbaRI3NWWOOwGrshI=";
   };
 
   nativeBuildInputs = [
