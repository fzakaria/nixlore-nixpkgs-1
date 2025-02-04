From: "MulliganSecurity" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/by-name/on/onionbalance/package.nix
Date: Tue, 04 Feb 2025 23:28:39 +0000
Message-ID: <379439.patch.b5017edcea42@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/b5017edcea4239f867b02923e60001c85ceaca0b
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/on/onionbalance/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
index 939e2ab45931..62538cde9b44 100644
--- a/pkgs/by-name/on/onionbalance/package.nix
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -26,8 +26,7 @@ let
     dontCheckRuntimeDeps = true;
     buildInputs = [ tor ];
     propagatedBuildInputs = [
-      (python312.withPackages (
-        ps: with ps; [
+with python312Packages;
           cryptography
           pycryptodomex
           pyyaml
