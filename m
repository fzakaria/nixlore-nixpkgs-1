From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: fix typo: `readDir` -> `dirOf`
Date: Mon, 12 May 2025 07:37:38 +0000
Message-ID: <406379.patch.63c815dd7975@nixpkgs.nixlore.dev>
In-Reply-To: <406379@nixpkgs.nixlore.dev>
References: <406379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406379/commits/63c815dd7975eed86954036b852c072e8434fcba
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example code here uses `dirOf`, not `readDir`. I assume this was
just a silly typo.
---
 lib/path/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 1284bed94bb0..a03f6a04cafd 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -382,7 +382,7 @@ in
               (splitRoot p).root
               (splitRoot p).subpath
 
-    - Trying to get the parent directory of `root` using [`readDir`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-readDir) returns `root` itself:
+    - Trying to get the parent directory of `root` using [`dirOf`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-dirOf) returns `root` itself:
 
           dirOf (splitRoot p).root == (splitRoot p).root
 
