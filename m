From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-md2man: 2.0.5 -> 2.0.6
Date: Tue, 17 Dec 2024 01:17:59 +0000
Message-ID: <365749.patch.a2c18fd65030@nixpkgs.nixlore.dev>
In-Reply-To: <365749@nixpkgs.nixlore.dev>
References: <365749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365749/commits/a2c18fd65030fddfd84b9ba79d864bc977651049
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-md2man/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-md2man/package.nix b/pkgs/by-name/go/go-md2man/package.nix
index bd2c19f824d2..f06d54a10974 100644
--- a/pkgs/by-name/go/go-md2man/package.nix
+++ b/pkgs/by-name/go/go-md2man/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "go-md2man";
-  version = "2.0.5";
+  version = "2.0.6";
 
   vendorHash = "sha256-aMLL/tmRLyGze3RSB9dKnoTv5ZK1eRtgV8fkajWEbU0=";
 
@@ -14,7 +14,7 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "cpuguy83";
     repo = "go-md2man";
-    sha256 = "sha256-UX9FajFqZApVFED3MYcq167iPwztnIck25ehfcOeFD8=";
+    sha256 = "sha256-wJnHgp+NPchXkR71ARLMjo4VryzgGkz2tYWPsC+3eFo=";
   };
 
   meta = with lib; {
