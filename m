From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-tools: enable tests
Date: Tue, 08 Jul 2025 19:04:14 +0000
Message-ID: <423565.patch.f4a9152f34cf@nixpkgs.nixlore.dev>
In-Reply-To: <423565@nixpkgs.nixlore.dev>
References: <423565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423565/commits/f4a9152f34cf7d727e44f51c0095955fd3098de5
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-tools/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/go/go-tools/package.nix b/pkgs/by-name/go/go-tools/package.nix
index 27feb8aeeec3..0f6dd8648fbd 100644
--- a/pkgs/by-name/go/go-tools/package.nix
+++ b/pkgs/by-name/go/go-tools/package.nix
@@ -19,8 +19,6 @@ buildGoModule rec {
 
   excludedPackages = [ "website" ];
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Collection of tools and libraries for working with Go code, including linters and static analysis";
     homepage = "https://staticcheck.io";
