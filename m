From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docs: correct CODEOWNERS to OWNERS
Date: Mon, 30 Dec 2024 22:12:15 +0000
Message-ID: <369505.patch.bd98340542c6@nixpkgs.nixlore.dev>
In-Reply-To: <369505@nixpkgs.nixlore.dev>
References: <369505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369505/commits/bd98340542c63041e9a75e053d2238efb5de23c5
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/haskell-modules/HACKING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index b05a63b15752..10ece9b484f6 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -351,5 +351,5 @@ Here are some additional tips that didn't fit in above.
         and work the new member into the `haskell-updates` rotation.
 
     1.  Optionally, have the new member add themselves to the Haskell
-        section in [`OWNERS`](../../../ci/CODEOWNERS).  This
+        section in [`OWNERS`](../../../ci/OWNERS).  This
         will cause them to get pinged on most Haskell-related PRs.
