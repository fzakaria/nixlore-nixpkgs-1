From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dm-haiku: remove erroned attribute
Date: Fri, 11 Dec 2026 22:59:19 +0000
Message-ID: <601074.patch.589156e70d93@nixpkgs.nixlore.dev>
In-Reply-To: <601074@nixpkgs.nixlore.dev>
References: <601074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601074/commits/589156e70d93158809f1d578ce1a6bef26d3bd5e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dm-haiku/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index cdfaa965ce33..93f92324a061 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -37,7 +37,6 @@ buildPythonPackage (finalAttrs: {
   pname = "dm-haiku";
   version = "0.0.17";
   pyproject = true;
-  __srtructuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
