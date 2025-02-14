From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.async_ssl: mark broken at version 0.14
Date: Fri, 14 Feb 2025 11:53:13 +0000
Message-ID: <382021.patch.c10392d0754b@nixpkgs.nixlore.dev>
In-Reply-To: <382021@nixpkgs.nixlore.dev>
References: <382021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382021/commits/c10392d0754bc7a049a349e801cf5b32724c7ceb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.14.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index c6210a966312..b8bb5e560167 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -163,6 +163,7 @@ with self;
     pname = "async_ssl";
     hash = "0ykys3ckpsx5crfgj26v2q3gy6wf684aq0bfb4q8p92ivwznvlzy";
     meta.description = "Async wrappers for SSL";
+    meta.broken = true;
     buildInputs = [ dune-configurator ];
     propagatedBuildInputs = [
       async
