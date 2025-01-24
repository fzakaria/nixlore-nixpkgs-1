From: "Allan Blanchard" <allan.blanchard0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages=5F5=5F3.ppxlib=5Fjane:_0.17.1_?= =?utf-8?q?=E2=86=92_0.17.2?=
Date: Fri, 24 Jan 2025 10:20:41 +0000
Message-ID: <376354.patch.db23b8e02997@nixpkgs.nixlore.dev>
In-Reply-To: <376354@nixpkgs.nixlore.dev>
References: <376354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376354/commits/db23b8e0299702e0c1cf63c8fbbffb0394298fff
X-GitHub-Login: AllanBlanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix compatibility with other PPX (e.g. ppx_globalize)
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 404dfd614fbd..575e624a6d60 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -1545,8 +1545,8 @@ with self;
     // (
       if lib.versionAtLeast ocaml.version "5.3" then
         {
-          version = "0.17.1";
-          hash = "sha256-kcGXqO1kFYds8KwLvpIQ7OKhqnp6JZs8WYYLi7o/nBw=";
+          version = "0.17.2";
+          hash = "sha256-AQJSdKtF6p/aG5Lx8VHVEOsisH8ep+iiml6DtW+Hdik=";
         }
       else
         {
