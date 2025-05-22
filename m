From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts: It's maintainer-list.nix not maintainers-list.nix
Date: Thu, 22 May 2025 00:12:06 +0000
Message-ID: <409585.patch.8cf475eb7781@nixpkgs.nixlore.dev>
In-Reply-To: <409585@nixpkgs.nixlore.dev>
References: <409585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409585/commits/8cf475eb7781c4112240a631ad4f1d97762b022a
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index d2ab587fb397..02d90afe441b 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -16,7 +16,7 @@ a given nixpkgs maintainer, equivalent to `lib.maintainers.${x} // { handle = x;
 
 This allows looking up a maintainer's attrset (including GitHub and Matrix
 handles, email address etc.) based on any of their handles, more correctly and
-robustly than text search through `maintainers-list.nix`.
+robustly than text search through `maintainer-list.nix`.
 
 ```
 ❯ ./get-maintainer.sh nicoo
