From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] mactop: 0.1.8 -> 0.1.9
Date: Tue, 06 Aug 2024 07:05:04 +0000
Message-ID: <332648.patch.305a2b04f237@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648/commits/305a2b04f2373281d3afa9280b1cd01dec230b87
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/context-labs/mactop/compare/refs/tags/v0.1.8...v0.1.9

Changelog: https://github.com/context-labs/mactop/releases/tag/v0.1.9
---
 pkgs/by-name/ma/mactop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 568898652e4b..660e642a33f6 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "mactop";
-  version = "0.1.8";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "context-labs";
     repo = "mactop";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BcBUOI5EE04ZTPoHGrNQjctsDFbMoe/6MZaLj/58c34=";
+    hash = "sha256-r9je+oeedQJsFBWWbOUcUls/EX0JZveUkmsXXtC8O0Q=";
   };
 
   vendorHash = "sha256-/KecVx4Gp776t8gFSO29E1q9v29nwrKIWZYCpj7IlSo=";
