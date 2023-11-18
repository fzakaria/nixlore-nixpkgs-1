From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: 0.9.2 -> 0.9.3
Date: Sat, 18 Nov 2023 00:00:59 +0000
Message-ID: <265825.c1817268784@nixpkgs.nixlore.dev>
In-Reply-To: <265825@nixpkgs.nixlore.dev>
References: <265825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265825#issuecomment-1817268784
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a merge conflict on `maintainers/maintainer-list.nix`:
```patch
diff --cc maintainers/maintainer-list.nix
index da13f66838ce,266eea1b7429..000000000000
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@@ -19307,6 -19179,18 +19307,21 @@@
      githubId = 168610;
      name = "Ricardo M. Correia";
    };
++<<<<<<< HEAD
++=======
+   wjlroe = {
+     email = "willroe@gmail.com";
+     github = "wjlroe";
+     githubId = 43315;
+     name = "William Roe";
+   };
+   wkral = {
+     email = "william.kral@gmail.com";
+     github = "wkral";
+     githubId = 105114;
+     name = "William Kral";
+   };
++>>>>>>> ff26471679a0 (scryer-prolog: add wkral as a maintainer)
    wladmis = {
      email = "dev@wladmis.org";
      github = "wladmis";

```
Could you rebase `master` against your branch, solve the conflict, then force-push the changes, @wkral?
