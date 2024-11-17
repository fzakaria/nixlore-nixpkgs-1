From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Sun, 17 Nov 2024 19:01:49 +0000
Message-ID: <356732.rc1845563031@nixpkgs.nixlore.dev>
In-Reply-To: <356732.patch.51da8b6b00c2@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev> <356732.patch.51da8b6b00c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#discussion_r1845563031
X-GitHub-Login: hsjobeki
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

This should then be a redirect to `#trivial-builder-writeClosure` thats the purpose of the redirects.json. If anyone visits the old link they will be redirected to the new function.
