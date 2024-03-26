From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] check-by-name: Remove now-unnecessary scripts/pinned-tool.json
Date: Tue, 26 Mar 2024 20:41:14 +0000
Message-ID: <299301.patch.b42fbdd7ea72@nixpkgs.nixlore.dev>
In-Reply-To: <299301@nixpkgs.nixlore.dev>
References: <299301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299301/commits/b42fbdd7ea72e95fad3e7595b68b440b6f4665a7
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not removed in https://github.com/NixOS/nixpkgs/pull/297901 so
that CI for that PR itself would not fail since CI runs from the base
branch.
---
 pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json

diff --git a/pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json b/pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json
deleted file mode 100644
index 350e71bffc79..000000000000
--- a/pkgs/test/nixpkgs-check-by-name/scripts/pinned-tool.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "rev": "b8697e57f10292a6165a20f03d2f42920dfaf973",
-  "ci-path": "/nix/store/w6w7khwfq6qzm4bsyijhg7m2kqv9f9jl-nixpkgs-check-by-name"
-}
