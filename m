From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lmstudio: 0.2.22 -> 0.2.23
Date: Sat, 11 May 2024 19:52:28 +0000
Message-ID: <310914.patch.1b09439e9813@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914/commits/1b09439e981304459597a3783a86ba81279fe92a
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/darwin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index 55871d8377b0..1922055cf86e 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -4,6 +4,7 @@
 , lib
 , meta
 , pname
+, revision
 , version
 }:
 stdenv.mkDerivation {
