From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Wed, 02 Jul 2025 06:50:38 +0000
Message-ID: <421104.rc2179261641@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177096366@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177096366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2179261641
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -50,99 +52,102 @@ This section describes in some detail how changes can be made and proposed with
>     git switch --create update-hello upstream/master
>     ```
>  
> -   To avoid having to download and build potentially many derivations, at the expense of using a potentially outdated version, you can base the branch off a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:
> +   To avoid potentially having to download and build many derivations, but at the expense of using an outdated version, you can base off a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:

> Should we drop "but at the expense of using an outdated version" entirely? It disrupts the flow of the sentence.

Agreed, removed. I stumbled over this on my first pass through as well.

> Also: I'm not _convinced_ that "base off a" is grammatically correct. Should it be "base off of a" or "base on a"? Not important, because "base off a" is perfectly understandable regardless.

On my first pass, I even had "base on" temporarily. Then wasn't sure and decided against it. "base off" is certainly wrong. "base off of" is correct, I think. I still went with "base on" now, because I grepped for it - and that's what we use in at least one other case as well. Now we use it consistently.
