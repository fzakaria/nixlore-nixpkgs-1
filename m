From: "Jessie Ross" <j@scjr.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] release-notes: Mention disable-by-default of command-not-found
Date: Fri, 13 Jun 2025 11:23:56 +0000
Message-ID: <416425.patch.9f9bd4f36f5c@nixpkgs.nixlore.dev>
In-Reply-To: <416425@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425/commits/9f9bd4f36f5c22b92f1947eb687602930fe97745
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index d87d4348d8fb..32d77abf746e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -18,6 +18,7 @@
 - `base16-builder` node package has been removed due to lack of upstream maintenance.
 - `gentium` package now provides `Gentium-*.ttf` files, and not `GentiumPlus-*.ttf` files like before. The font identifiers `Gentium Plus*` are available in the `gentium-plus` package, and if you want to use the more recently updated package `gentium` [by sil](https://software.sil.org/gentium/), you should update your configuration files to use the `Gentium` font identifier.
 - `space-orbit` package has been removed due to lack of upstream maintenance. Debian upstream stopped tracking it in 2011.
+- `command-not-found` package is now disabled by default; it works only for nix-channels based systems, and requires setup for it to work.
 
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
