From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guile-git-0.7.0
Date: Tue, 27 Aug 2024 10:49:09 +0000
Message-ID: <337090.c2312187636@nixpkgs.nixlore.dev>
In-Reply-To: <337090@nixpkgs.nixlore.dev>
References: <337090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337090#issuecomment-2312187636
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that this issue is caused by `libgit2` version `1.8.1`. To temporarily resolve it, you should consider using the guix/guile-git/libgit2 before commit `2cc76299592fb976313830db8fd6e7887e492d35`.
> 
> Relevant links:
> 
>     * https://gitlab.com/guile-git/guile-git/-/issues/30
> 
>     * [libgit2: 1.7.2 -> 1.8.1; python312Packages.pygit2: 1.14.1 -> 1.15.0 #317275](https://github.com/NixOS/nixpkgs/pull/317275)
> 
> 
> Once the upstream resolved this issue, updating to the next version of `guile-git` should resolve this issue.

What do you mean by guix/guile-git/libgit2? Where can I find that?
