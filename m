From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Sun, 17 Nov 2024 19:08:29 +0000
Message-ID: <356732.rc1845564069@nixpkgs.nixlore.dev>
In-Reply-To: <356732.rc1845563031@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev> <356732.rc1845563031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#discussion_r1845564069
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

I kind of assumed that, but then didn't find, at a quick glance, any redirect that didn't follow the pattern `X` -> `index.html#X` pattern. Thus, I wasn't really sure what that file was about. Will add it in the next iteration.

Ah.. it was only added two days ago. That explains it!
