From: "Jimmi Dyson" <jimmidyson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govulncheck: Use latest go
Date: Mon, 24 Feb 2025 11:06:34 +0000
Message-ID: <384736.patch.7867d6d5f61b@nixpkgs.nixlore.dev>
In-Reply-To: <384736@nixpkgs.nixlore.dev>
References: <384736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384736/commits/7867d6d5f61b0156a2a93ed4ac3916fbfaf6ce40
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govulncheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/govulncheck/package.nix b/pkgs/by-name/go/govulncheck/package.nix
index 52d54a3faf81..1b252daa3f31 100644
--- a/pkgs/by-name/go/govulncheck/package.nix
+++ b/pkgs/by-name/go/govulncheck/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
   replaceVars,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "govulncheck";
   version = "1.1.4";
 
