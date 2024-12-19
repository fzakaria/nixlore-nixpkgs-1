From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] inkscape-extensions.inkstitch: simplify fetchFromGitHub
Date: Thu, 19 Dec 2024 18:19:57 +0000
Message-ID: <366606.patch.cd87669d6f04@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606/commits/cd87669d6f040611e6e28bfd56c5d5772c40c560
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions/inkstitch/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
index 298be459e3f6..ae6862d9bfd3 100644
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "inkstitch";
     repo = "inkstitch";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-CGhJsDRhElgemNv2BXqZr6Vi5EyBArFak7Duz545ivY=";
   };
 
