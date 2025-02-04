From: "MulliganSecurity" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/on/onionbalance/package.nix
Date: Tue, 04 Feb 2025 23:28:41 +0000
Message-ID: <379439.patch.186f5a021033@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/186f5a0210337505b0cfa4728a3a7339fc5774f9
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/on/onionbalance/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
index 230074da7cae..bb399f49530d 100644
--- a/pkgs/by-name/on/onionbalance/package.nix
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -55,9 +55,7 @@ with python312Packages;
     format = "pyproject";
     dontCheckRuntimeDeps = true;
     buildInputs = [ tor ];
-    propagatedBuildInputs = [
-      (python312.withPackages (
-        ps: with ps; [
+    dependencies = with python312Packages; [
           cryptography
           pycryptodomex
           pyyaml
