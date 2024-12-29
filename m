From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ranger: add lucasew as maintainer
Date: Sun, 29 Dec 2024 13:58:08 +0000
Message-ID: <369127.patch.cb04fd78edcf@nixpkgs.nixlore.dev>
In-Reply-To: <369127@nixpkgs.nixlore.dev>
References: <369127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369127/commits/cb04fd78edcf439c1a94dc72af74527571f21148
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ra/ranger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 16bd891f18b7..ee29fda9b2e0 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -77,6 +77,7 @@ python3Packages.buildPythonApplication rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       toonn
+      lucasew
       magnetophon
     ];
     mainProgram = "ranger";
