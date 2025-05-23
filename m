From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdncheck: 1.1.18 -> 1.1.19
Date: Fri, 23 May 2025 19:43:19 +0000
Message-ID: <410281.patch.a7d367eaaf02@nixpkgs.nixlore.dev>
In-Reply-To: <410281@nixpkgs.nixlore.dev>
References: <410281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410281/commits/a7d367eaaf02cd763c36517a47f10d1261b6bebe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/cdncheck/compare/refs/tags/v1.1.18...refs/tags/v1.1.19

Changelog: https://github.com/projectdiscovery/cdncheck/releases/tag/v1.1.19
---
 pkgs/by-name/cd/cdncheck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdncheck/package.nix b/pkgs/by-name/cd/cdncheck/package.nix
index 9736275892aa..4c74cb1c8f05 100644
--- a/pkgs/by-name/cd/cdncheck/package.nix
+++ b/pkgs/by-name/cd/cdncheck/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "cdncheck";
-  version = "1.1.18";
+  version = "1.1.19";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
