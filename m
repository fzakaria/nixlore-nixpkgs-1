From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ko/kopia/package.nix
Date: Mon, 27 Jan 2025 23:13:49 +0000
Message-ID: <377435.patch.d45fa2611a86@nixpkgs.nixlore.dev>
In-Reply-To: <377435@nixpkgs.nixlore.dev>
References: <377435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377435/commits/d45fa2611a86dbeed349670ff2934378851bf8ec
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
index 5bb2ee533ac5..f0923741a7a5 100644
--- a/pkgs/by-name/ko/kopia/package.nix
+++ b/pkgs/by-name/ko/kopia/package.nix
@@ -5,8 +5,8 @@ buildGoModule rec {
   version = "0.19.0";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "kopia";
+    repo = "kopia";
     tag = "v${version}";
     hash = "sha256-PfxMs9MwoI+4z8vZ1sVlIEal3TOmA06997jWwShNfrE=";
   };
