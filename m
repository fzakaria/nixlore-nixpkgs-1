From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Tue, 19 Nov 2024 18:06:46 +0000
Message-ID: <356732.rc1848827069@nixpkgs.nixlore.dev>
In-Reply-To: <356732.rc1845563031@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev> <356732.rc1845563031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#discussion_r1848827069
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -1418,9 +1418,6 @@
>    "trivial-builder-symlinkJoin": [
>      "index.html#trivial-builder-symlinkJoin"
>    ],
> -  "trivial-builder-writeReferencesToFile": [
> -    "index.html#trivial-builder-writeReferencesToFile"

So I added that redirect, but now I get an error in CI:

```
        > Keys of the redirects mapping must correspond to some identifier in the source.
       >     - trivial-builder-writeReferencesToFile
       >
       >     This can happen when an identifier was removed or renamed.
       >     Please update doc/redirects.json or nixos/doc/manual/redirects.json!
```

I guess I did the wrong thing there.
