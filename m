From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Tue, 19 Nov 2024 18:04:46 +0000
Message-ID: <356732.rc1848824912@nixpkgs.nixlore.dev>
In-Reply-To: <356732.rc1845563031@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev> <356732.rc1845563031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#discussion_r1848824912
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

> This should then be a redirect to `#trivial-builder-writeClosure`

Did that!
