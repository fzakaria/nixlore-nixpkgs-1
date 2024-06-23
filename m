From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-core: fix cargoDeps hash
Date: Sun, 23 Jun 2024 13:18:52 +0000
Message-ID: <321960.patch.7f8742bb5129@nixpkgs.nixlore.dev>
In-Reply-To: <321960@nixpkgs.nixlore.dev>
References: <321960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321960/commits/7f8742bb5129473a80c59f8dbe4eec22f23ace9d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index b0a84ed3fbdb..92d4e9f67362 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -33,7 +33,7 @@ let
     cargoDeps = rustPlatform.fetchCargoTarball {
       inherit src;
       name = "${pname}-${version}";
-      hash = "sha256-m0xP4fIFgInkUeAy4HqfTKHEiqmWpYO8CgKzxg+WXiU=";
+      hash = "sha256-g+vqjR6objN1LwqBJ0BAiCFlgPLrJH+aKoLMD9e89zw=";
     };
 
     nativeBuildInputs = [
