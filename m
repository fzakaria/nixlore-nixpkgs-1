From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.spidev: nixfmt
Date: Mon, 12 May 2025 16:35:51 +0000
Message-ID: <406498.patch.cbbee4641ef3@nixpkgs.nixlore.dev>
In-Reply-To: <406498@nixpkgs.nixlore.dev>
References: <406498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406498/commits/cbbee4641ef3321011091ba0afe1777359e7e70d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spidev/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/spidev/default.nix b/pkgs/development/python-modules/spidev/default.nix
index aaa0db17b597..346ebc5a60e6 100644
--- a/pkgs/development/python-modules/spidev/default.nix
+++ b/pkgs/development/python-modules/spidev/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   version = "3.7";
   pyproject = true;
 
-
   src = fetchFromGitHub {
     owner = "doceme";
     repo = "py-spidev";
