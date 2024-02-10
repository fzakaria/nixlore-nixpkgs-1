From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] specup: Add to release-haskell tests
Date: Sat, 10 Feb 2024 17:15:24 +0000
Message-ID: <287824.patch.a79fcea21db3@nixpkgs.nixlore.dev>
In-Reply-To: <287824@nixpkgs.nixlore.dev>
References: <287824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287824/commits/a79fcea21db3799d12374b5f6d1e008d00bc51bb
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 78c04aa7c4da..b3b664e5626f 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -344,6 +344,7 @@ let
         sourceAndTags
         spacecookie
         spago
+        specup
         splot
         stack
         stack2nix
