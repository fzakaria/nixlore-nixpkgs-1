From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taoup: disable auto update
Date: Tue, 24 Dec 2024 23:03:42 +0000
Message-ID: <368019.patch.91dced6048f7@nixpkgs.nixlore.dev>
In-Reply-To: <368019@nixpkgs.nixlore.dev>
References: <368019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368019/commits/91dced6048f729212922995831d71b67d629aa4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taoup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/taoup/package.nix b/pkgs/by-name/ta/taoup/package.nix
index 3243c6a8ca76..6dd95c8ca094 100644
--- a/pkgs/by-name/ta/taoup/package.nix
+++ b/pkgs/by-name/ta/taoup/package.nix
@@ -11,6 +11,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "taoup";
+  # nixpkgs-update: no auto update
   version = "1.1.23";
 
   src = fetchFromGitHub {
