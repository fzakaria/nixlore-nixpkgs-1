From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/README: fix nixos-render-docs link
Date: Fri, 15 Nov 2024 19:45:20 +0000
Message-ID: <356261.patch.d6268cebf872@nixpkgs.nixlore.dev>
In-Reply-To: <356261@nixpkgs.nixlore.dev>
References: <356261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356261/commits/d6268cebf87260f3fb0ebbbe64722d6198b4f065
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was unintentionally broken in 571c71e6f73af34a229414f51585738894211408

(cherry picked from commit 8809585e6937d0b07fc066792c8c9abf9c3fe5c4)
---
 doc/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/README.md b/doc/README.md
index d54b312da851..36e1dd9adef1 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -21,7 +21,7 @@ Rendered documentation:
 - [Unstable (from master)](https://nixos.org/manual/nixpkgs/unstable/)
 - [Stable (from latest release)](https://nixos.org/manual/nixpkgs/stable/)
 
-The rendering tool is [nixos-render-docs](../pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
+The rendering tool is [nixos-render-docs](../pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
 
 ## Contributing to this documentation
 
