From: "Taha YASSINE" <yassinetaha1997@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape/textext: add missing dependency
Date: Mon, 25 Dec 2023 23:45:37 +0000
Message-ID: <276812.patch.9d1683ffa96b@nixpkgs.nixlore.dev>
In-Reply-To: <276812@nixpkgs.nixlore.dev>
References: <276812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276812/commits/9d1683ffa96ba8ce818142d5c3e3f4003f6e1d28
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions/textext/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
index c049458808a5..10d9a91883ac 100644
--- a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
@@ -58,6 +58,8 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.lxml
     python3.pkgs.cssselect
     python3.pkgs.numpy
+
+    python3.pkgs.pygobject3
   ];
 
   # strictDeps do not play nicely with introspection setup hooks.
