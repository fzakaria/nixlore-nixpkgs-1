From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] style: fmt
Date: Mon, 14 Oct 2024 11:48:27 +0000
Message-ID: <348518.patch.815f904dc82d@nixpkgs.nixlore.dev>
In-Reply-To: <348518@nixpkgs.nixlore.dev>
References: <348518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348518/commits/815f904dc82d9af0090199bd03551118146837c8
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kontroll/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kontroll/package.nix b/pkgs/by-name/ko/kontroll/package.nix
index b6abf744ae18..6f15ab8309a4 100644
--- a/pkgs/by-name/ko/kontroll/package.nix
+++ b/pkgs/by-name/ko/kontroll/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   protobuf,
-  darwin
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
