From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: include nixdoc for `lib.fetchers`
Date: Fri, 06 Dec 2024 15:15:59 +0000
Message-ID: <362453.patch.a9ad5e332563@nixpkgs.nixlore.dev>
In-Reply-To: <362453@nixpkgs.nixlore.dev>
References: <362453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362453/commits/a9ad5e332563dff20cb97f4c4ad3085b0387716e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #362196
---
 doc/doc-support/lib-function-docs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 61671bd39059..ac71539ac262 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -48,6 +48,10 @@
       name = "path";
       description = "path functions";
     }
+    {
+      name = "fetchers";
+      description = "functions which can be reused across [fetchers](#chap-pkgs-fetchers)";
+    }
     {
       name = "filesystem";
       description = "filesystem functions";
