From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/README.md: Mention the alphabetical sorting in the documentation
Date: Wed, 13 Nov 2024 14:22:30 +0000
Message-ID: <355678.patch.ee85ee8b8363@nixpkgs.nixlore.dev>
In-Reply-To: <355678@nixpkgs.nixlore.dev>
References: <355678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355678/commits/ee85ee8b83630a5bf6d80505617bfa7cb2df4179
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 doc/README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/README.md b/doc/README.md
index eb664ce59059..09a38d9dabbe 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -95,6 +95,7 @@ Inlining HTML is not allowed. Parts of the documentation gets rendered to variou
 #### Roles
 
 If you want to link to a man page, you can use `` {manpage}`nix.conf(5)` ``. The references will turn into links when a mapping exists in [`doc/manpage-urls.json`](./manpage-urls.json).
+Please keep the `manpage-urls.json` file alphabetically sorted.
 
 A few markups for other kinds of literals are also available:
 
