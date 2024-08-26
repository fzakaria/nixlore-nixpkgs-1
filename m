From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.notty_async: init at v0.17
Date: Mon, 26 Aug 2024 18:51:08 +0000
Message-ID: <337528.patch.67888222c4f8@nixpkgs.nixlore.dev>
In-Reply-To: <337528@nixpkgs.nixlore.dev>
References: <337528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337528/commits/67888222c4f8035a0e8760619a7aadfd6a6a14f5
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 43db542b5a1f..3a90ca278b62 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -897,6 +897,18 @@ with self;
     ];
   };
 
+  notty_async = janePackage {
+    pname = "notty_async";
+    hash = "sha256-zD9V2vtgCJfjj4DAQLReGIno2SLeryukCPgScyoQFP0=";
+    meta.description = "An Async driver for Notty";
+    propagatedBuildInputs = [
+      ppx_jane
+      notty
+      async
+      core_unix
+    ];
+  };
+
   numeric_string = janePackage {
     pname = "numeric_string";
     hash = "sha256-cU5ETGfavkkiqZOjehCYg06YdDk8W+ZDqz17FGWHey8=";
