From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl2505: mention addition of `goSum` to `buildGoModule`
Date: Sat, 26 Apr 2025 19:52:16 +0000
Message-ID: <401225.c2832571547@nixpkgs.nixlore.dev>
In-Reply-To: <401225@nixpkgs.nixlore.dev>
References: <401225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401225#issuecomment-2832571547
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how to fix it:

```diff
diff --git a/doc/redirects.json b/doc/redirects.json
index 627b413728..3ac3f123c6 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -431,6 +431,9 @@
   "typst-package-scope-and-usage": [
     "index.html#typst-package-scope-and-usage"
   ],
+  "var-go-goSum": [
+    "index.html#var-go-goSum"
+  ],
   "var-meta-teams": [
     "index.html#var-meta-teams"
   ],
```

Command to run:

```console
$ nix-shell doc
$ redirects add-content var-go-goSum index.html
```
