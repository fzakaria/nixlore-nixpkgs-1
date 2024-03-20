From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Wed, 20 Mar 2024 02:06:10 +0000
Message-ID: <293838.c2008563172@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2008563172
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Therefore you do not want the source code repository, you want a very specific eyecandy. You are naming it in a misleading way - and arguing for it in a misleading way too.
> 
> issue trackers exist outside of the source tree, therefore i don't want the source code repository? i know that's being overly literal, but i don't know what you're actually trying to say.

Your intention is to allow only eye-candy **forges** or forge-like sites, and call them a generic and misleading name "repository"

> ok, so the repository page of those projects simply won't link to the issue tracker. i don't think that's a huge deal.

Repositories that are not `meta.repositories`.

I have not seen such an ironic stance since the C keyword `const` not meaning constant.

> no, only an http-browsable source tree is an acceptable value, as the documentation states

Why such a discrimination (against ~~ugly~~ non-eyecanded repos), I ask again?

>     1. fetchgit puts its files in a garbage-collected, deduplicated, cached file store.

Was this an argument for or against using fetchgit?

> 
>     2. people do complain about nix build speeds being slow.  it's the main downside of nix.

In the worst of cases, you can grab the raw git command.

> additional mental load of:
> 
>     1. remembering/looking up the command to do that
> 
>     2. reconstructing the git url from the fetcher, or entering a nix repl to evaluate `src.gitRepoUrl`
> 
>     3. deciding which files to download
> 
>     4. deciding where to put those files
> 
>     5. remembering to remove those files when you're done

There is a thing called [shell script](https://www.oreilly.com/library/view/unix-power-tools/0596003307/). It can automate a tuckload of boring and forgettable tasks.

> > Like making all of them using GitHub exclusively?
> 
> what?
> 
> this proposal works equally well with sites like gitea, gitlab, and SourceHut. it can even work with custom solutions like `git.kernel.org`.

You are not targetting general-purpose repositories, but a very specific style of site.
In other words, you are targetting *forges*.

> 
> 95% of software projects have some form of http-browsable source tree, and those that don't can simply not set the field and be no worse off than if the field didn't exist.

1. Then your arguments about being hard to find those source trees are weaker than mine about multi-valued backup mirrors.
2. Arguments that rely on *percentages* and **minorities** are very funny sometimes.

> and when you click the url labeled "repository" you should go to the project's repository.

_"But only if its project's repository is an HTTP-browsable eyecandied site"_ - FTFY.
