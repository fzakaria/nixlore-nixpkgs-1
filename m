From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] jansson: split outputs
Date: Wed, 12 Jun 2024 05:03:09 +0000
Message-ID: <319221.patch.7bde538b0985@nixpkgs.nixlore.dev>
In-Reply-To: <319221@nixpkgs.nixlore.dev>
References: <319221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319221/commits/7bde538b09855752d07c1c0e3abf015031d941cc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jansson/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ja/jansson/package.nix b/pkgs/by-name/ja/jansson/package.nix
index 17abf3ded3df..bb0035b97669 100644
--- a/pkgs/by-name/ja/jansson/package.nix
+++ b/pkgs/by-name/ja/jansson/package.nix
@@ -12,6 +12,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "jansson";
   version = "2.14";
 
+  outputs = [
+    "dev"
+    "out"
+  ];
+
   src = fetchFromGitHub {
     owner = "akheron";
     repo = "jansson";
